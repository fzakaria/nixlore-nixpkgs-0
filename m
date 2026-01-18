From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsshd: fix tests on Darwin
Date: Sun, 18 Jan 2026 10:55:46 +0000
Message-ID: <481262.c3765166692@nixpkgs.nixlore.dev>
In-Reply-To: <481262@nixpkgs.nixlore.dev>
References: <481262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481262#issuecomment-3765166692
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481262`
Commit: [`dd2a01cf4162f7dbd3a347e3fb701616e17da1f9`](https://github.com/NixOS/nixpkgs/commit/dd2a01cf4162f7dbd3a347e3fb701616e17da1f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dd2a01cf4162f7dbd3a347e3fb701616e17da1f9..pull/481262/head))
Merge: [`204acd6bc0a04bb531bcd318fc3018e8ca9438cc`](https://github.com/NixOS/nixpkgs/commit/204acd6bc0a04bb531bcd318fc3018e8ca9438cc)

Logs: https://github.com/ljxfstorm/nixpkgs-review-gha/actions/runs/21110337389

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tsshd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tsshd

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- tsshd

---

Error logs: `x86_64-darwin`

tsshd
<pre>source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./cmd/tsshd
Building subPackage ./tsshd
buildPhase completed in 1 minutes 27 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
2026/01/18 10:55:08 failed to sufficiently increase receive buffer size (was: 768 kiB, wanted: 7168 kiB, got: 6144 kiB). See https://github.com/quic-go/quic-go/wiki/UDP-Buffer-Sizes for details.
--- FAIL: TestQUIC_RespectMTU (0.06s)
    quic_test.go:381: client failure: client failed to dial QUIC server: quic dail [127.0.0.1:52149] failed: write udp [::]:50937-&gt;127.0.0.1:52149: sendmsg: operation not permitted
--- FAIL: TestQUIC_CertValidation (0.01s)
    quic_test.go:470: Valid client certificate should succeed: quic dail [127.0.0.1:65313] failed: write udp [::]:55136-&gt;127.0.0.1:65313: sendmsg: operation not permitted
FAIL
FAIL	github.com/trzsz/tsshd/tsshd	4.301s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- tsshd

---

Error logs: `aarch64-darwin`

tsshd
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./cmd/tsshd
Building subPackage ./tsshd
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
2026/01/18 10:44:53 failed to sufficiently increase receive buffer size (was: 768 kiB, wanted: 7168 kiB, got: 6144 kiB). See https://github.com/quic-go/quic-go/wiki/UDP-Buffer-Sizes for details.
--- FAIL: TestQUIC_RespectMTU (0.00s)
    quic_test.go:381: client failure: client failed to dial QUIC server: quic dail [127.0.0.1:59322] failed: write udp [::]:58235-&gt;127.0.0.1:59322: sendmsg: operation not permitted
--- FAIL: TestQUIC_CertValidation (0.00s)
    quic_test.go:470: Valid client certificate should succeed: quic dail [127.0.0.1:52192] failed: write udp [::]:55535-&gt;127.0.0.1:52192: sendmsg: operation not permitted
FAIL
FAIL	github.com/trzsz/tsshd/tsshd	2.323s
FAIL</pre>
