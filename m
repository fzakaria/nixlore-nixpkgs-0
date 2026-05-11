From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet: reduce update time
Date: Mon, 11 May 2026 16:28:51 +0000
Message-ID: <518144.rc3220510091@nixpkgs.nixlore.dev>
In-Reply-To: <518144.patch.a8b045259983@nixpkgs.nixlore.dev>
References: <518144@nixpkgs.nixlore.dev> <518144.patch.a8b045259983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518144#discussion_r3220510091
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/binary/update.sh b/pkgs/development/compilers/dotnet/binary/update.sh
> @@ -314,54 +336,60 @@ update() {
> [...]
> -        echo "  };
> +    for rid in "${rids[@]}"; do
> +      echo "    $rid = ["
> +      aspnetcore_target_packages "${aspnetcore_version}" "$rid"
> +      netcore_target_packages "${runtime_version}" "$rid"
> +      echo "    ];"
> +    done
> +    echo "  };

Each RID's `netcore_host_packages`/`aspnetcore_target_packages`/`netcore_target_packages` block is independent, so the loop could fan out in parallel. Background each iteration into a numbered tmpfile, wait, then concatenate in order. Doing it at the RID level also lets you keep `generate_package_list` itself simple.
