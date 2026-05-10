From: "cohei" <cohei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccusage: init at 18.0.11
Date: Sun, 10 May 2026 08:43:17 +0000
Message-ID: <453892.c4414864975@nixpkgs.nixlore.dev>
In-Reply-To: <453892@nixpkgs.nixlore.dev>
References: <453892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453892#issuecomment-4414864975
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package currently fails at runtime with a missing consola dependency:

I reproduced the issue. Root cause is a bug in `pnpmConfigHook` (`$pnpmWorkspaces` array expansion under `__structuredAttrs`). I've worked around it in this PR.
