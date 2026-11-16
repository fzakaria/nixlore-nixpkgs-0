From: "emilioziniades" <emilioziniades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cook-cli: 0.39.0 -> 0.41.1
Date: Mon, 16 Nov 2026 07:23:24 +0000
Message-ID: <588169.c6910139722@nixpkgs.nixlore.dev>
In-Reply-To: <588169@nixpkgs.nixlore.dev>
References: <588169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588169#issuecomment-6910139722
X-GitHub-Login: emilioziniades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the output from the linked github actions, it seems like the build fails due to the tests failing, see here:
https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43655300586/job/132632433063#step:6:3321.

They are all the same error about binding to a port e.g.
```
cook-cli> thread 'the_global_aisle_file_is_shared_but_not_located' (133065) panicked at tests/aisles_api_test.rs:122:53:
cook-cli> bind ephemeral port: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
```

I suspect this is more a feature of the actions runner than the package itself.
