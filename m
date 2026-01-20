From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: Systemd unit-linking script rewrite for 60x speedups
Date: Tue, 20 Jan 2026 21:27:08 +0000
Message-ID: <479442.c3775029632@nixpkgs.nixlore.dev>
In-Reply-To: <479442@nixpkgs.nixlore.dev>
References: <479442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479442#issuecomment-3775029632
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, there’s a few instances of “copy the symlink file verbatim” to preserve the original (possibly relative) target and not introduce another indirection. Though I’m not sure this is what you are referencing.

That is exactly what I was talking about and it's exactly what my version took significant care not to change the behavior of.

> So I’m tempted to just merge the go impl for now.

I would recommend against merging this as is at least on the grounds that:

- There should only be one implementation. If we're switching to Go or Rust or whatever, we should not retain any others.
- The timing metrics are completely unnecessary noise.
- When I first looked at this PR, I saw numerous issues in the Go code that I was going to leave a review about until I decided to just try doing this in Rust myself. So if we're going to merge the Go version, I would like someone to review the Go code with a fine tooth comb. I suspect I would find similar issues in your Rust version if it was just a transliteration of the Go version.

Regardless, one of the reasons I decided to avoid this PR is because this whole `generateUnits` system is an area I've long thought needed to be rearchitected to begin with. For instance, I would like to dissolve the distinction between "upstream", `systemd.units`, and `systemd.packages`, and just have a common underlying mechanism that they all boil down to. I'd also like to switch the actual linking / enabling and such to be based on systemd `presets`. Each of these is its own significantly larger task though.

With all that in mind, I will leave it to others in the systemd team to decide if this should be iterated on and merged. To be completely clear: I'm not against it; there's just plenty that needs to be done before this is merge-worthy, and I have other, more substantial plans for this part of NixOS already.
