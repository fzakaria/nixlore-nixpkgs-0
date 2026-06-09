From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lute: init at 1.0.0
Date: Tue, 09 Jun 2026 20:52:30 +0000
Message-ID: <511134.rc3383774759@nixpkgs.nixlore.dev>
In-Reply-To: <511134.patch.6cd2088d0019@nixpkgs.nixlore.dev>
References: <511134@nixpkgs.nixlore.dev> <511134.patch.6cd2088d0019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511134#discussion_r3383774759
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lute/update.nu b/pkgs/by-name/lu/lute/update.nu
> @@ -0,0 +1,52 @@
> [...]
> +  let attr_name = $file.name | path parse | get "stem"
> +
> +  let output = ^nurl $tune.remote $tune.revision --fetcher fetchFromGitHub --overwrite-str name $attr_name
> +  $"\(($output)\)\n"
> +}
> +
> +let new_sources = ($lute | str join) + ($dependencies | str join)
> +mut new_file = $file_text | str replace --regex "###_SOURCES_START_###(.|\n)+###_SOURCES_END_###" $"###_SOURCES_START_###\n($new_sources)###_SOURCES_END_###"

It would probably better to write a nix file completely and import that instead of doing those comments.
