From: "Jack Maloney" <jmmaloney4@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rke2: fix BoringCrypto ldflag mismatch causing fatal startup error
Date: Thu, 30 Apr 2026 17:27:58 +0000
Message-ID: <515111.patch.c160abc7fc27@nixpkgs.nixlore.dev>
In-Reply-To: <515111@nixpkgs.nixlore.dev>
References: <515111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515111/commits/c160abc7fc27ae8cf7ca7c90761a9d2b9b6062d8
X-GitHub-Login: jmmaloney4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When GOEXPERIMENT=boringcrypto is set, Go's runtime.Version() returns
a string like "go1.26.1-X:boringcrypto" instead of "go1.26.1". The
k3s ValidateGolang() check does an exact string comparison between the
UpstreamGolang ldflag and runtime.Version(), so the mismatch causes
rke2 to fatal immediately on startup.

Append "-X:boringcrypto" to the UpstreamGolang ldflag value to match
what runtime.Version() reports when built with BoringCrypto.

Fixes: https://github.com/NixOS/nixpkgs/issues/515110
