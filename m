From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 2026.07.0 -> 2026.08.1
Date: Sun, 13 Sep 2026 18:32:47 +0000
Message-ID: <552747.c5655237620@nixpkgs.nixlore.dev>
In-Reply-To: <552747@nixpkgs.nixlore.dev>
References: <552747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552747#issuecomment-5655237620
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## In the release notes, they say:

> Running the Neo4j platform requires a pre-installed, compatible Java Virtual Machine (JVM), we are currently supporting both Java SE 21 and Java SE 25. Note that Java SE 21 support will end with the upcoming Neo4j Enterprise Edition Long-Term Support (LTS) release. To prevent potential service disruptions, we strongly encourage migrating to Java SE 25.

I think we should switch to Java 25 now rather than wait to do it later.

---

> In accordance with [RFC 10015](https://www.rfc-editor.org/rfc/rfc10015.html), legacy SSL / TLS 1.2 key exchange methods are being deprecated.  This deprecation applies to Diffie-Hellman (DH) over finite fields (FFDHE), RSA, and static Elliptic Curve Diffie-Hellman (ECDH) cipher suites. To prevent future service disruption, we strongly advise transitioning to TLS 1.3.  For most deployments, TLS 1.3 will already be automatically used.

Maybe we should add a release note to nixpkgs. I don't see how we can verify that it no longer uses `legacy SSL/TLS 1.2 key exchange methods`.

---

Based on my (non-exhaustive) tests, everything seems to be working fine
