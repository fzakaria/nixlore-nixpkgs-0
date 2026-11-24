From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyphen: refactor, update, and add new languages
Date: Tue, 24 Nov 2026 14:02:39 +0000
Message-ID: <584346.rc4681107286@nixpkgs.nixlore.dev>
In-Reply-To: <584346.patch.e5ef995155b0@nixpkgs.nixlore.dev>
References: <584346@nixpkgs.nixlore.dev> <584346.patch.e5ef995155b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584346#discussion_r4681107286
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyphen/dictionaries.nix b/pkgs/by-name/hy/hyphen/dictionaries.nix
> @@ -1,666 +1,591 @@
> [...]
> +            let
> +              filenameExtension = lib.match ".*(\\.[^.]+)$" (lib.baseNameOf readmeFilePath);
> +            in
> +            if filenameExtension == null then "" else lib.head filenameExtension
> +          }"
> +          if ${lib.boolToString embeddedReadme}; then
> +            README_FILE_PATH="$(mktemp)"
> +            printf "%s\n\n" "This document was generated automatically by NixOS. It contains comments from the hyphenation dictionary file for ${shortDescription} (${shortName}). Please refer to the original file for more information." > "$README_FILE_PATH"

```suggestion
            printf "%s\n\n" "This document was generated automatically by nixpkgs. It contains comments from the hyphenation dictionary file for ${shortDescription} (${shortName}). Please refer to the dictionary file for more information." > "$README_FILE_PATH"
```
