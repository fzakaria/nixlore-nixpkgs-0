From: "MichailiK" <MichailiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtas: 1.4.6 -> 1.4.7
Date: Mon, 16 Mar 2026 13:29:00 +0000
Message-ID: <500402.rc2940389721@nixpkgs.nixlore.dev>
In-Reply-To: <500402.patch.e0038eae38f0@nixpkgs.nixlore.dev>
References: <500402@nixpkgs.nixlore.dev> <500402.patch.e0038eae38f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500402#discussion_r2940389721
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtas/package.nix b/pkgs/by-name/li/libtas/package.nix
> @@ -22,20 +24,23 @@
> [...]
> +    # Fix build with gcc15
> +    (fetchpatch2 {
> +      url = "https://github.com/clementgallet/libTAS/commit/9699b158c522cf778bcdf626d0520fdd0a8b83aa.patch?full_index=1";
> +      hash = "sha256-vM1f6rvKIFyzEGJ7k+b/Zp4gAv8u6mdDUD5evV+hCJU=";
>      })
> +    # Capabilities cannot be set in Nix derivations,
> +    # so the `setcap` invocation in the install hook must be removed.
> +    ./0001-remove-setcap-install-hook.patch

Nix derivations of course can't add capabilities to binaries. While libTAS doesnt necessarily need the `CAP_CHECKPOINT_RESTORE` capability, it would be great to provide some way to give libTAS the capability.

For NixOS users, it would likely be desirable to add `programs.libtas.{enable,package}` options, which uses `security.wrappers` to give libTAS the capability. I could do that in this PR or a separate PR if desired.

I'm not sure what Nix users (running a different distro) could do to give libTAS the capability. Perhaps some kind of of wrapper could be provided that can somehow give libTAS the capability? Or should non-NixOS users be ignored for now? Any suggestions/advice are welcome.

<hr>

In addition, I am thinking of making this patch also replace [these instructions](https://github.com/clementgallet/libTAS/blob/7eaa44c472bbc60d0fa6d45829e01f1a40c58b9b/src/program/main.cpp#L233-L237) to ones that are applicable for Nix/NixOS users:
```cpp
int ret = cap_set_proc(cap);
if (ret == -1) {
    std::cerr << "Setting CAP_CHECKPOINT_RESTORE capability to libTAS will allow some optimizations during savestates." << std::endl;
    std::cerr << "To do that, run the following command: `sudo setcap cap_checkpoint_restore+eip \"$(which libTAS)\"`" << std::endl;
}
```
