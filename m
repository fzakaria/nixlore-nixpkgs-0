From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adbfs-rootless: drop
Date: Sat, 23 May 2026 09:54:54 +0000
Message-ID: <523025.rc3292550290@nixpkgs.nixlore.dev>
In-Reply-To: <523025.rc3292537284@nixpkgs.nixlore.dev>
References: <523025@nixpkgs.nixlore.dev> <523025.rc3292537284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523025#discussion_r3292550290
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -272,6 +272,8 @@ mapAliases {
>    abseil-cpp_202301 = throw "abseil-cpp_202301 has been removed as it was unused in tree"; # Added 2025-08-09
>    abseil-cpp_202501 = throw "abseil-cpp_202501 has been removed as it was unused in tree"; # Added 2025-09-15
>    acd-cli = throw "adc-cli has been removed as it was unmaintained"; # Added 2026-05-02
> +  adb-sync = throw "'adb-sync' has been removed, as it depends on fuse2"; # Added 2026-05-22
> +  adbfs-rootless = throw "'adbfs-rootless' has been removed, as it depends on fuse2"; # Added 2026-05-22

Briefly yes. i replaced <fuse.h> with <fuse3/fuse.h> and a function call as well. Upstream has not been updated in 5 years, so this falls into the drop bucket to me.
