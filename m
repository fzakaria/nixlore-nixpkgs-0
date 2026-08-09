From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: add enableFIPS feature
Date: Sun, 09 Aug 2026 14:44:59 +0000
Message-ID: <453273.r4891640760@nixpkgs.nixlore.dev>
In-Reply-To: <453273@nixpkgs.nixlore.dev>
References: <453273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453273#pullrequestreview-4891640760
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry for my delayed response.

> I'll remove the reference to openssl 3.1.2 in all-packages.nix. I'm also fine with marking openssl-fips (v3.1.2) as insecure.

[pkgs/README.md](https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package) explicitly advise against introducing new packages with known vulnerabilities.

Here are some possible ways that you could push this:
1. Maintain a properly patched OpenSSL 3.3.6 in Nixpkgs and keep its security patches up-to-date.
   - You will likely become a maintainer of the poenssl 3.3.6 package responsible for updating the patches.
   - Ontroducing a new openssl version requires areement from current maintainers and the @NixOS/security-review team.
2. Maintain them out-of-tree (probably inside a flake under your control), and optionally implement mechanisms on the Nixpkgs side to facillitate such down-stream usage.
   - We coul discuss about what to include.
     E.g., implement the `enableFIPS` logic here and the actual package in the downstream flake.
3. Implement the `enableFIPS` logic here and expect the operators to construct working packages.
   - The change would bw challenging to test and require sophisticated test logic maintainers can run easily.
