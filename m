From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lasuite-docs{,-frontend,-collaboration-server}: 4.1.0 -> 4.2.0
Date: Mon, 05 Jan 2026 10:42:18 +0000
Message-ID: <473649.rc2661055718@nixpkgs.nixlore.dev>
In-Reply-To: <473649.rc2659791008@nixpkgs.nixlore.dev>
References: <473649@nixpkgs.nixlore.dev> <473649.rc2659791008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473649#discussion_r2661055718
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lasuite-docs/package.nix b/pkgs/by-name/la/lasuite-docs/package.nix
> @@ -58,6 +58,8 @@ python.pkgs.buildPythonApplication rec {
>    patches = [
>      # Support configuration throught environment variables for SECURE_*
>      ./secure_settings.patch
> +    # Fix creation of unsafe C function in postgresql migrations
> +    ./postgresql_fix.patch

No, i don't think they can because:
- for the first patch, we explicitly disable security features introduced by the developers to force the use of HTTPS (which is mainly used by the NixOS test to be able to test) and knowing their policy, I don't think they will accept to remove those features. I mean I can try but I can't promise anything.
- for the second patch, I don't think so, because it deletes Django-generated code, which will be regenerated each time we `makemigrations`. Also, other systems than NixOS need this code to run :( (or include a preStart thing like we did).
