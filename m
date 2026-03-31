From: "vitorpavani" <vitorpavani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak-config-cli: 6.4.0 -> 6.5.0
Date: Tue, 31 Mar 2026 09:25:55 +0000
Message-ID: <505158.c4161187736@nixpkgs.nixlore.dev>
In-Reply-To: <505158@nixpkgs.nixlore.dev>
References: <505158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505158#issuecomment-4161187736
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Superseded by #505242, which fixes the build failure by adding `doCheck = false`.

Root cause: 6.5.0 introduced GraalVM Polyglot/Truffle for JavaScript variable substitution (`JavaScriptEvaluatorTest`) and all integration tests require Docker/Testcontainers — neither available in the Nix sandbox. The `mvnHash` also differs as a result of skipping test artifact downloads.
