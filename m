From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spire: 1.15.5 -> 1.16.0
Date: Mon, 09 Nov 2026 01:51:29 +0000
Message-ID: <583833.c6730342825@nixpkgs.nixlore.dev>
In-Reply-To: <583833@nixpkgs.nixlore.dev>
References: <583833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583833#issuecomment-6730342825
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would also fix the build failure. See https://github.com/spiffe/spire/commit/3916a4c9f107c6a60fec8bcc6cd2b5149a8a6f5f

```
--- FAIL: TestUniqueIDAttribute (0.00s)
    uniqueid_test.go:17: 
        	Error Trace:	/build/source/pkg/common/x509svid/uniqueid_test.go:17
        	Error:      	Not equal: 
        	            	expected: "2.5.4.45=#13206333343036663962313263656234663963393438333138633537396239303562"
        	            	actual  : "2.5.4.45=c3406f9b12ceb4f9c948318c579b905b"
        	            	
        	            	Diff:
        	            	--- Expected
        	            	+++ Actual
        	            	@@ -1 +1 @@
        	            	-2.5.4.45=#13206333343036663962313263656234663963393438333138633537396239303562
        	            	+2.5.4.45=c3406f9b12ceb4f9c948318c579b905b
        	Test:       	TestUniqueIDAttribute
FAIL
FAIL	github.com/spiffe/spire/pkg/common/x509svid	0.027s
FAIL
```

ZHF: #584347
Hydra: https://hydra.nixos.org/build/352701597
