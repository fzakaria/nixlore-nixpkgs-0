From: "mortyccp" <mortyccp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPnpmDeps: pnpm 11 build spams logs on darwin and gets SIGKILL on GHA runners
Date: Tue, 30 Jun 2026 19:17:27 +0000
Message-ID: <525627.c4847135150@nixpkgs.nixlore.dev>
In-Reply-To: <525627@nixpkgs.nixlore.dev>
References: <525627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525627#issuecomment-4847135150
X-GitHub-Login: mortyccp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The root cause is a V8 `std::hash` ODR violation in Node.js 24, not pnpm itself. See the detailed analysis here: https://github.com/NixOS/nixpkgs/issues/536039#issuecomment-4846977926
