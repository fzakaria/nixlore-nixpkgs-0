From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] subconverter: init at 0.9.0-unstable-2025-11-08
Date: Fri, 19 Dec 2025 22:57:23 +0000
Message-ID: <472539.rc2636517169@nixpkgs.nixlore.dev>
In-Reply-To: <472539.patch.1c69604e91aa@nixpkgs.nixlore.dev>
References: <472539@nixpkgs.nixlore.dev> <472539.patch.1c69604e91aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472539#discussion_r2636517169
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quickjspp/package.nix b/pkgs/by-name/qu/quickjspp/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
> +
> +  meta = {
> +    description = "QuickJS C++ wrapper";
> +    homepage = "https://github.com/ftk/quickjspp";
> +    license = lib.licenses.cc0;
> +    maintainers = with lib.maintainers; [ moraxyc ];
> +    mainProgram = "quickjspp";

The mainProgram is set to "quickjspp" but this package is a C++ wrapper library, not an executable program. Looking at the package, there are no binaries being installed - only headers and libraries (as indicated by the cmake build without any explicit binary installation). The mainProgram field should be removed as this is a library package, not an application.
```suggestion

```
