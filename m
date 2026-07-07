From: "CameronCandau" <CameronCandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Tue, 07 Jul 2026 08:40:22 +0000
Message-ID: <530138.rc3534880888@nixpkgs.nixlore.dev>
In-Reply-To: <530138.rc3456541148@nixpkgs.nixlore.dev>
References: <530138@nixpkgs.nixlore.dev> <530138.rc3456541148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138#discussion_r3534880888
X-GitHub-Login: CameronCandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix
> @@ -0,0 +1,159 @@
> [...]
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ProtonDriveApps";
> +    repo = "sdk";
> +    tag = "cli/v${finalAttrs.version}";

Thanks for the review!

I found that `auth login` returns 400 unless the embedded CLI version uses the format expected by Proton...

https://github.com/user-attachments/assets/8a3cbb90-5f21-49b3-a7d0-10edbb94d70a

So I changed `CLI_VERSION` to explicitly use that instead of this date format from finalAttrs.version.

https://github.com/NixOS/nixpkgs/blob/4f25a936bce67453e6ca972fc30a57fb91a64bb0/pkgs/by-name/pr/proton-drive-cli/package.nix#L115

I could derive `CLI_VERSION` from the package version plus a substring of the rev to remove that duplication, but wanted to point this out first and check whether it’s acceptable for the nixpkgs package version to differ from the embedded CLI version like this.
