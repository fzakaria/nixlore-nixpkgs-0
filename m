From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg.directories: enable by default on stateVersion >= 27.05
Date: Mon, 30 Nov 2026 20:40:34 +0000
Message-ID: <584936.rc4745200647@nixpkgs.nixlore.dev>
In-Reply-To: <584936.patch.4e1dd6206bb7@nixpkgs.nixlore.dev>
References: <584936@nixpkgs.nixlore.dev> <584936.patch.4e1dd6206bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584936#discussion_r4745200647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
> @@ -16,6 +16,11 @@
> 
> +- `xdg.directories.enable` now defaults to `true` on `system.stateVersion >= 27.05`, which will cause `$XDG_CACHE_HOME`, `$XDG_CONFIG_HOME`, `$XDG_DATA_HOME`, and `$XDG_STATE_HOME` environment variables to be set to the values that should be used as a fallback if the variables are not set, as per [XDG Base Directory specification](https://specifications.freedesktop.org/basedir-spec/latest/).
> +  Theoretically, this should have no effect on compliant applications, but some applications only comply when they see those variables set, and otherwise just spam into the `$HOME` directory.
> +  This is wrong, but, hopefully, those applications at least know to *not* ignore their old files/directories in `$HOME` if those already exist.
> +  Otherwise, some breakage is going to happen.

**Theoretically** but that is the point. If applications followed XDG properly, then the files would not be there in the first place but somewhere in .config, .local, .cache or similar. Also many applications do not follow that spec, so this only has a small effect on programs that dump stuff into your home directory.
Also, many use the old locations if files/directory are there.

But this is just based on hopes and desires and for some applications this will make people think they lost their data when they e.g.: move to a new machine and copy their home directory. Where I grew up with Linux, that is a very common thing to do.

Also people are not supposed to bump their stateVersion, but they often to it and learned to do it with home-manager, so even if they are not supposed to do it, some will do it 😅 

The main problem with this change is, that it is not actionable for users. No one knows which applications this will affect and what the consequences of this are. I am pretty sure it would work fine for most, but the user experience for the ones where it does not work is pretty terrible. For other breaking changes we can hint people and instruct them what they are supposed to do to avoid breakages but here we can just tell them: try it out and see what fails.

---

```suggestion
  Theoretically, this should have no effect on compliant applications, but some applications only follow the spec when those variables set, and otherwise just write into the `$HOME` directory.
  This will make some some applications look like they lost their data and for those the their data directory should be moved.
```
