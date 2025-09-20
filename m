From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.dashy: init
Date: Sat, 20 Sep 2025 03:43:00 +0000
Message-ID: <443896.c3314487403@nixpkgs.nixlore.dev>
In-Reply-To: <443896@nixpkgs.nixlore.dev>
References: <443896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443896#issuecomment-3314487403
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only reason I used `yq-go` in the first place is because dashy doesn't parse JSON, so `lib.generators.toYaml` wouldn't work. I wasn't aware `formats.yaml` existed - perhaps it didn't at the time. The perfectionist in me would prefer something that doesn't add another derivation and just adds it directly to `$out`, but I think it's better to go with the standard here.

Turns out `formats.yaml.generate` is just a wrapper around `remarshal` - I can pretty much just swap `yq-go` for `remarshal` to get the benefits of both.
