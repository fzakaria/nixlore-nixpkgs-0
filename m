From: "binyaaminofficial" <binyaaminofficial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libsoup: libsoup: heap buffer over-read via integer underflow in soup_filter_input_stream_read_until()
Date: Tue, 28 Jul 2026 02:02:05 +0000
Message-ID: <545680.c5099062618@nixpkgs.nixlore.dev>
In-Reply-To: <545680@nixpkgs.nixlore.dev>
References: <545680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545680#issuecomment-5099062618
X-GitHub-Login: binyaaminofficial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This tracking issue addresses a heap buffer over-read security vulnerability (CVE-2026-66337) in libsoup. The flaw stems from an unsigned integer underflow in soup_filter_input_stream_read_until() when parsing multipart HTTP responses, which could allow a malicious server to cause application crashes or heap memory disclosure.
How to Fix
Update the Package:
Update your Nix channels or flake inputs once the patched libsoup update propagates into your active NixOS channel (e.g., nixos-unstable or nixos-26.05).
Temporary Mitigation:
Until a secure update is applied, try to avoid connecting to untrusted or potentially malicious HTTP servers that could exploit parser responses.
