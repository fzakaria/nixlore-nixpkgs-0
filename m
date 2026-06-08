From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system/etc/etc: Specified symlinks not put in /etc bindmount
Date: Mon, 08 Jun 2026 11:25:48 +0000
Message-ID: <505475.c4648463038@nixpkgs.nixlore.dev>
In-Reply-To: <505475@nixpkgs.nixlore.dev>
References: <505475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505475#issuecomment-4648463038
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I see the issue. It's a variation of the previous one.

The issue is that we have an overlay that consists of an immutable lowerdir (the erofs image that we build), and a mutable upperdir. When we boot or switch into a new generation, we recreate the overlayfs with a new lowerdir but the same upperdir from before.

Because of this, changes to the new lowerdir never passed as file operations through the overlayfs, and so a file that was deleted in the previous generation would still have a whiteout in the upperdir, which hides the file in the lowerdir, and nothing removes this whiteout. Similarly, modifications to files will create entries in the upperdir that will continue to shadow files in the lowerdir, and so declaratively managed files will never go back to their declarative content. Even deleting modified files will not help, because then you end up with a whiteout in the upperdir.

This is a change in behaviour from the perl-based system, and probably not desirable, since there is no easy way to remove the upperdir files/whiteouts to reveal the nixos-managed versions that sit in the lowerdir.

I think that we should extend the current reconciliation function to not only clear opaque markers, but also remove from the upperdir any files that shadow things in the nixos-managed metadata. This would ensure that declaratively managed files always take over user modifications in the upperdir. Only files in the upperdir that are not present in the declarative lowerdir would survive.
Of course, this means that the user will lose their modifications, but this seems to be the logical thing to expect when the nixos config is supposed to manage those files, and is also what the perl code did.

I'm not sure how to do this atomically though. We might need to basically create a new upperdir for the new mount, copy over the files that we want to keep, create the new mount, make it the active one, and then clean up the old upperdir. That would also avoid the current kind of weird situation where we use the same upperdir for two overlayfs mounts at the same time while switching. The perl code was also not doing this reconciliation atomically though, so maybe it's not so much of a concern.

I am in the process of re-implementing the etc overlay code in rust in nixos-init, because these things are really messy to deal with in bash. In rust we can actually use nice APIs around direct syscalls that make it both a lot nicer to write and to handle errors, and is more efficient, we also get the nicer new mount API that lets us construct the overlay without all the temporary mountpoints. So I think I will finalise that, and then fix this issue there. I'll see if I can get a PR up somewhere this week, it would be great if you could give this some testing then.
