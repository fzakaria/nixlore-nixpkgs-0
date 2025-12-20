From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/actual: Fix access denied errors by exposing user, group and dataDir options
Date: Sat, 20 Dec 2025 13:19:15 +0000
Message-ID: <470256.c3677818461@nixpkgs.nixlore.dev>
In-Reply-To: <470256@nixpkgs.nixlore.dev>
References: <470256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470256#issuecomment-3677818461
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems like a workaround that I'd use for programs that do not support saving user data elsewhere, not for a program that supports this. I was following the Actual documentation and expected it to work, since that's what services.actual.settings's description tells you to do and nowhere it says that some options wouldn't work.

The advantage of bind mounts is that this approach always works on any program, without needing to maintain any options on the module. But I agree that there's a discoverability issue.

> I don't really see how having a hidden option that only partially works is better than having a real option that explicitly tells the user what to do tbh?

It shouldn't have been a hidden option. It should require `mkForce` to set this option so that users will notice that this isn't intended with the current way the module is structured.

> But even if using the mount workaround I'd say at least the user+group commit should be added, since that's important if you want to properly set permissions to your files and not have actual's folder (or https key) (and ALL its parent directories) chmoded to 777. (using dynamic users for stuff that deals with stateful data is kinda weird actually)

Systemd will automatically use an existing system user account with the correct name if a service uses `DynamicUser`. What I don't understand is why anything would need to be 777 when using a DynamicUser since when you bind mount a directory somewhere, the permissions of parent directories are irrelevant. Also, from [systemd.exec](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html):

> If a statically allocated user or group of the configured name already exists, it is used and no dynamic user/group is allocated.

So you should be able to chown stuff by just creating a `actual` user without any modifications to the service or module. But I agree that this is something people usually don't know about and is hard to discover.

---

To summarize my thoughts:

I think from a purely technical point of view using bind mounts is the better and simpler way to handle this, as it will always work with any existing module without having to add any new options or users. But I do see that there is currently no good way to inform users about this in NixOS, so having a maintained option like this is probably easier to use and better for discoverability.

I do have some technical remarks on the current implementation which I'll add in a separate review, but in favor of usability I'm fine with merging this if you can address these.
