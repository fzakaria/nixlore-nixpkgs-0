From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq1: init at 1.10.2
Date: Fri, 26 Jun 2026 06:12:30 +0000
Message-ID: <534826.rc3479478980@nixpkgs.nixlore.dev>
In-Reply-To: <534826.rc3479350066@nixpkgs.nixlore.dev>
References: <534826@nixpkgs.nixlore.dev> <534826.rc3479350066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534826#discussion_r3479478980
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bisq1/package.nix b/pkgs/by-name/bi/bisq1/package.nix
> @@ -0,0 +1,258 @@
> [...]
> +    xz
> +    gnupg
> +  ];
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "bisq";
> +      exec = "bisq";

Thanks for the feedback. Can you elaborate on why? `wrapProgram` puts bisq on the path, so the bare name should work. My investigation shows that 700+ packages use just the bare name, while only six use a full path, and I have not figured out if there's something that ties those six together.
