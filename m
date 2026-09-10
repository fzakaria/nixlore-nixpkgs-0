From: "BohdanTkachenko" <BohdanTkachenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-hub: init at 2.12.2
Date: Thu, 10 Sep 2026 02:06:15 +0000
Message-ID: <524225.rc3974819973@nixpkgs.nixlore.dev>
In-Reply-To: <524225.rc3786371376@nixpkgs.nixlore.dev>
References: <524225@nixpkgs.nixlore.dev> <524225.rc3786371376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524225#discussion_r3974819973
X-GitHub-Login: BohdanTkachenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-hub/update.sh b/pkgs/by-name/an/antigravity-hub/update.sh
> @@ -0,0 +1,110 @@
> [...]
> +  --arg root_arm "Antigravity-arm64" \
> +  '{
> +    version: $ver,
> +    sources: {
> +      "x86_64-linux": { url: $url_x64, sha256: $hash_x64, sourceRoot: $root_x64 },
> +      "aarch64-linux": { url: $url_arm, sha256: $hash_arm, sourceRoot: $root_arm }
> +    }
> +  }' > "$SOURCE_JSON"

sources.json is gone. Version, build ID and per-platform hashes live in package.nix and the script uses update-source-version per system, same pattern as antigravity-cli. Tested by downgrading the file to 2.5.0 and running it: it reproduced the 2.12.2 file exactly.
