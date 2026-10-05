From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: mark unsupported interpreter with `meta.problems.unsupportedPython`
Date: Mon, 05 Oct 2026 17:03:29 +0000
Message-ID: <540720.c5999219569@nixpkgs.nixlore.dev>
In-Reply-To: <540720@nixpkgs.nixlore.dev>
References: <540720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540720#issuecomment-5999219569
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt @MattSturgeon I forgot to consider the `<pkg>.overridePythonAttrs` compatibility issue, and I am trying to address this.

Should we continue to support `<pkg>.overridePythonAttrs (f: p: { disabled = false; })` for compatibility purposes? Or should we print an error message telling users to remove/add `meta.problems.unsupportedPython` instead?

The former is doable by hacking `overridePythonAttrs`.
