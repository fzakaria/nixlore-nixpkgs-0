From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sgx-psw: 2.25 -> 2.27; sgx-azure-dcap-client: 1.12.3 -> 1.13.0-pre0; nixos/aesmd: unbreak; sgx-sdk: drop
Date: Tue, 24 Mar 2026 17:45:43 +0000
Message-ID: <489368.c4120205521@nixpkgs.nixlore.dev>
In-Reply-To: <489368@nixpkgs.nixlore.dev>
References: <489368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489368#issuecomment-4120205521
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdaniels5757 Good catch, looks like sgx-psw breaks on protobuf_34. I've rebased on master and pinned to protobuf_33 for now.

```diff
-  sgx-psw = callPackage ../os-specific/linux/sgx/psw { };
+  sgx-psw = callPackage ../os-specific/linux/sgx/psw {
+    protobuf = protobuf_33;
+  };
```
