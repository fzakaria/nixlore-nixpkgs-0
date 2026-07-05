From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus-cpp: init at 0.10.0
Date: Sun, 05 Jul 2026 10:16:32 +0000
Message-ID: <537184.rc3524681693@nixpkgs.nixlore.dev>
In-Reply-To: <537184.rc3520827490@nixpkgs.nixlore.dev>
References: <537184@nixpkgs.nixlore.dev> <537184.rc3520827490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537184#discussion_r3524681693
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/xeus-cpp/default.nix b/pkgs/applications/editors/jupyter-kernels/xeus-cpp/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  xeus-cpp = callPackage ./xeus-cpp.nix { };
> +
> +  mkKernelSpec = std: {
> +    displayName = builtins.replaceStrings [ "c++" ] [ "C++ " ] std;
> +    argv = [
> +      "${xeus-cpp}/bin/xcpp"
> +      "-std=${std}"
> +      "-f"

They're baked into `xcpp` (since I believe `xcpp` is tightly coupled to running with the ones it's built against, so it doesn't make sense to do anything else)
