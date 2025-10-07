From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azurite: 3.35.0 fails to build on aarch64-darwin
Date: Tue, 07 Oct 2025 23:12:11 +0000
Message-ID: <449650.c3379001264@nixpkgs.nixlore.dev>
In-Reply-To: <449650@nixpkgs.nixlore.dev>
References: <449650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449650#issuecomment-3379001264
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bit awkward.

Including optional dependencies (in this case `keytar`) results in a build failure since `keytar` uses the broken `node-addon-api@4.3.0` which is the cause of the C compiler error. This isn't fixed until `node-addon-api@5.1.0` (https://github.com/nodejs/node-addon-api/commit/a8afb2d73c368a23ab9ed157b67e1cf8587d39c4). Since `keytar` is now archived, we can't fix it there and propagate it among consumers.

Excluding optional dependencies (with `npm ci --omit=optional`) also fails because `@vscode/vsce` pulls in `@vscode/vsce-sign` which has all of its platform-specific variants as optional dependencies. Unfortunately, `@vscode/vsce-sign` has an `install` script which tries to ensure the right platform-specific variant is installed.

Trying to use `--ignore-scripts` in `npmInstallFlags` seems to do nothing and results in the same error above.
