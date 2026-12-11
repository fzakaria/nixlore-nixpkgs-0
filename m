From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sis: init at 1.0.1
Date: Fri, 11 Dec 2026 08:29:53 +0000
Message-ID: <600240.rc4885143027@nixpkgs.nixlore.dev>
In-Reply-To: <600240.rc4878121126@nixpkgs.nixlore.dev>
References: <600240@nixpkgs.nixlore.dev> <600240.rc4878121126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600240#discussion_r4885143027
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sis/package.nix b/pkgs/by-name/si/sis/package.nix
> @@ -0,0 +1,36 @@
> +{

Well, @evanwporter has a point there. At NixOS, we don’t operate on the assumption that "people will surely realize this isn't a good idea." If you structure a package so that it builds successfully in a non-systemd environment but then remains completely non-functional, you create a problem for the user—one they won't be able to understand. That is not how `nixpkgs` works. The fundamental dogma of Nix is: "if it builds, it works." Your approach violates this dogma, and that is not acceptable. You have exactly two viable options:
1. Your package fails during the build phase—ideally with an error message such as: "**non-systemd** environment; <package-name> will not work."
2. Your package fails during the check or test phase, with a similar error message.
