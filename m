From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: test the package before reading config
Date: Sun, 09 Aug 2026 21:50:46 +0000
Message-ID: <550905.c5234020951@nixpkgs.nixlore.dev>
In-Reply-To: <550905@nixpkgs.nixlore.dev>
References: <550905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550905#issuecomment-5234020951
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah so eval performance degraded and cannot be more optimized for this case, any guard that inspects the package first adds one hasUnfreeLicense call per derivation. Alternative is to drop `assert prevStage.libiconv == prevStage.darwin.libiconv;`

Opened #550915  instead
