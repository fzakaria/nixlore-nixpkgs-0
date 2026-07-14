From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] briefcase: init at 0.4.4
Date: Tue, 14 Jul 2026 14:12:21 +0000
Message-ID: <534663.c4970157762@nixpkgs.nixlore.dev>
In-Reply-To: <534663@nixpkgs.nixlore.dev>
References: <534663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534663#issuecomment-4970157762
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the upstream puts a upper bound of <6.0 to charset[^1], which is not compatible with the nixpkgs version[^2]. But the problem that led them to put that upper bound shouldn't be happening anymore, so I asked them to allow v6[^3].

If they don't want to do that for some reason, I think we should be able to remove/loosen the bound in a `postPatch` step with `substituteInPlace`.

[^1]: https://github.com/beeware/briefcase/blob/f52245041120502b5978290c4a96521bca2c4b0a/pyproject.toml#L87
[^2]: https://github.com/NixOS/nixpkgs/pull/522321
[^3]: https://github.com/beeware/briefcase/pull/2714#issuecomment-4970072626
