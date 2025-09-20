From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.dashy: init
Date: Sat, 20 Sep 2025 03:39:41 +0000
Message-ID: <443896.c3314484678@nixpkgs.nixlore.dev>
In-Reply-To: <443896@nixpkgs.nixlore.dev>
References: <443896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443896#issuecomment-3314484678
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think for the custom settings we could check the content of `<dashy.url>/conf.yml` and compare it to the settings. Here is the dirty draft of the implementation: [TheRealGramdalf/nixpkgs@dashy-ui-test...pedorich-n:dashy-ui-test-with-custom](https://github.com/TheRealGramdalf/nixpkgs/compare/dashy-ui-test...pedorich-n:dashy-ui-test-with-custom).

Good one, that's pretty much the ideal test!

> I also changed from `yq-go` to `formats.yaml` because I was getting some weird 2 vs 4 spaces indentation issues.

The only reason I used `yq-go` in the first place is because dashy doesn't parse JSON, so `lib.generators.toYaml` wouldn't work. I wasn't aware `formats.yaml` existed - perhaps it didn't at the time. The perfectionist in me would prefer something that doesn't add another derivation and just adds it directly to `$out`, but I think it's better to go with the standard here.

> Do you think it's worth adding another test in this PR?

I don't see why not, I'm not emotionally attached to the current one
