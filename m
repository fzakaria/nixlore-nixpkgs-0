From: "0qln" <0qln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-json: cannot handle custom feeds
Date: Wed, 03 Sep 2025 10:07:54 +0000
Message-ID: <439338.c3248589401@nixpkgs.nixlore.dev>
In-Reply-To: <439338@nixpkgs.nixlore.dev>
References: <439338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439338#issuecomment-3248589401
X-GitHub-Login: 0qln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I have executed the nuget-to-json command from a different cwd now, and I get a different error:
```
curl: (22) The requested URL returned error: 401
```

I have edited the for loop at line 32 now:
```
for index in "${sources[@]}"; do
    if [[ -d "$index" ]]; then
        continue
    fi

    remote_sources+=("$index")

    echo "run curl: $index"
    base_address=$(
        curl --compressed --netrc-optional -fsSL "$index" |
            jq -r '.resources[] | select(."@type" == "PackageBaseAddress/3.0.0")."@id"'
    )
    if [[ ! "$base_address" == */ ]]; then
        base_address="$base_address/"
    fi
    base_addresses[$index]="$base_address"
done
```

output:
```
run curl: https://api.nuget.org/v3/index.json
run curl: https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
curl: (22) The requested URL returned error: 401
```

so my guess is that nuget-to-json is having problems with the azure authentication? at least that would explain why it works for "nuget.bepinex.dev" and not for "pkgs.dev.azure.com"
