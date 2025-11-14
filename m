From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> 0.12.2
Date: Fri, 14 Nov 2025 00:04:15 +0000
Message-ID: <428369.rc2525302892@nixpkgs.nixlore.dev>
In-Reply-To: <428369.patch.2e38aa1b3e3b@nixpkgs.nixlore.dev>
References: <428369@nixpkgs.nixlore.dev> <428369.patch.2e38aa1b3e3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428369#discussion_r2525302892
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracy/cpm-no-hash.patch b/pkgs/by-name/tr/tracy/cpm-no-hash.patch
> @@ -0,0 +1,20 @@
> [...]
> ++++ b/cmake/CPM.cmake
> +@@ -778,11 +778,11 @@ function(CPMAddPackage)
> +       # Application set a custom unique directory name
> +       set(download_directory ${CPM_SOURCE_CACHE}/${lower_case_name}/${CPM_ARGS_CUSTOM_CACHE_KEY})
> +     elseif(CPM_USE_NAMED_CACHE_DIRECTORIES)
> +-      string(SHA1 origin_hash "${origin_parameters};NEW_CACHE_STRUCTURE_TAG")
> +-      set(download_directory ${CPM_SOURCE_CACHE}/${lower_case_name}/${origin_hash}/${CPM_ARGS_NAME})
> ++      #string(SHA1 origin_hash "${origin_parameters};NEW_CACHE_STRUCTURE_TAG")

Just get rid of this line instead of commenting it.
