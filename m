From: "M0streng0" <M0streng0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caido: Desktop entry uses AppRun
Date: Fri, 17 Apr 2026 06:39:49 +0000
Message-ID: <479482.c4265958070@nixpkgs.nixlore.dev>
In-Reply-To: <479482@nixpkgs.nixlore.dev>
References: <479482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479482#issuecomment-4265958070
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the PR page I've left a review. The suggestion is to replace:
```
--replace-fail "Exec=AppRun --no-sandbox %U" "Exec=caido-desktop"
```

with:
```
--replace-fail "Exec=AppRun --no-sandbox %U" "Exec=${pname} %U"
```

This way it preservers as well the caido URI.
