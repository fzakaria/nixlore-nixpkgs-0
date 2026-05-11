From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet: reduce update time
Date: Mon, 11 May 2026 17:15:22 +0000
Message-ID: <518144.rc3220791136@nixpkgs.nixlore.dev>
In-Reply-To: <518144.rc3220510091@nixpkgs.nixlore.dev>
References: <518144@nixpkgs.nixlore.dev> <518144.rc3220510091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518144#discussion_r3220791136
X-GitHub-Login: corngood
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

This is a good idea, but I kind of had it in mind to replace this with a python script (i.e. if we're going to use one for workloads, we could have it do all of this as well), so I'm not sure it's worth the trouble.  This is also pretty fast because it's typically all HEAD requests.
