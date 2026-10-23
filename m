From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceDependencies: only resolve newDependency if drv depends on it
Date: Fri, 23 Oct 2026 05:24:46 +0000
Message-ID: <577272.c6358078043@nixpkgs.nixlore.dev>
In-Reply-To: <577272@nixpkgs.nixlore.dev>
References: <577272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577272#issuecomment-6358078043
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the patch. There was a reason for the order of the conditionals, but it is not relevant any more: originally the `!hasAttr` case returned `true` to handle automatically the case where the dependency was introduced by another replacement (https://github.com/NixOS/nixpkgs/commit/af3a3f64df031eba799c5ac5137a2f8446770c91#diff-7e52c0df0a0cd466b1cf6a737f776bcc4dca52bf11a500bed2a4d91196e3bcf5R141-R145) so the order really mattered, but I changed it to `false` after some months to prevent useless builds (https://github.com/NixOS/nixpkgs/commit/965289e5e07243f1cde3212d8bcaf726d36c5c46).
