From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpi-client: 7.2.0 -> 7.2.1
Date: Fri, 20 Mar 2026 18:12:27 +0000
Message-ID: <501471.c4100070443@nixpkgs.nixlore.dev>
In-Reply-To: <501471@nixpkgs.nixlore.dev>
References: <501471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501471#issuecomment-4100070443
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For your `devpi-web` fix:

```sh
disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
  # https://github.com/devpi/devpi/issues/1114
  "test_dont_index_deleted_mirror"
];
```

then add `stdenv` to the inputs at the top.
