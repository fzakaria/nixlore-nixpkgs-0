From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Mon, 29 Sep 2025 20:09:05 +0000
Message-ID: <447265.c3348867779@nixpkgs.nixlore.dev>
In-Reply-To: <447265@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#issuecomment-3348867779
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing on Linux, didn't notice this error in my test. Turns out this was due to the default stripping phase in Nix's stdenv. If performed, the bundled bun runtime is executed instead of the final claude binary, thus version 1.2.19 is shown. I updated the derivation and tested in a Linux VM, now the build succeeded. A similar workaround is also in place for `copilot-language-server`.
