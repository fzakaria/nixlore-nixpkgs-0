From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitrokey-app2: 2.3.5 -> 2.4.1, fix SVG display
Date: Thu, 04 Sep 2025 08:23:42 +0000
Message-ID: <439296.rc2321253003@nixpkgs.nixlore.dev>
In-Reply-To: <439296.rc2320268631@nixpkgs.nixlore.dev>
References: <439296@nixpkgs.nixlore.dev> <439296.rc2320268631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439296#discussion_r2321253003
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nitrokey-app2/default.nix b/pkgs/tools/security/nitrokey-app2/default.nix
> @@ -1,42 +1,34 @@
> [...]
> -    hash = "sha256-zhTDr4GyE4jridK3ee8ae3v5behMbuo86q9WdrBVqQg=";
> +    hash = "sha256-nzhhtnKKOHA+Cw1y+BpYsyQklzkDnmFRKGIfaJ/dmaQ=";
>    };
>  
> -  nativeBuildInputs = with python3.pkgs; [
> +  build-system = [
>      poetry-core
> -    wrapQtAppsHook

I tend to disagree, because nitrokey-app2 on nixpkgs master is just wrapped once and a comment in the hook says that all [non-binary files are skipped](https://github.com/NixOS/nixpkgs/blob/711f39d3dd4681421fe4276953114ee32b8bfd11/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh#L84-L85).

Maybe wrapQtAppsHook runs first and only sees a non-binary python script and skips it. Then wrapPythonProgram runs and creates a binary wrapper for the scrip. But it could also be configured to create a non-binary shell wrapper script and then even the reverse hook order wouldn't work. Also double wrapping isn't necessary if the correct arguments are passed in the first place (which I try in this PR).
