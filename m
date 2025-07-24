From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron-cash: fix secp256k1 lib name change
Date: Thu, 24 Jul 2025 09:33:52 +0000
Message-ID: <427999.r3050880370@nixpkgs.nixlore.dev>
In-Reply-To: <427999@nixpkgs.nixlore.dev>
References: <427999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427999#pullrequestreview-3050880370
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I checked (built and tested transaction signing) that libsecp256k1 0.6 itself is compatible with electron-cash (as mentioned in https://github.com/Electron-Cash/Electron-Cash/issues/3009#issuecomment-3112695668).

But I don't think we should ignore the version check completely. This would delay the incompatibility issue into runtime (because it's python) without being noticed. Please still pin on `libsecp256k1.so.6` to at least alarm for manual checking when there is another ABI breaking change.

Also I think we need to cherry pick #427320 into here so that two changes are merged together.
