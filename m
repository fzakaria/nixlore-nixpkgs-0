From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: 8.4.15 -> 8.4.16, 8.3.28 -> 8.3.29, 8.2.29 -> 8.2.30, fixes CVE-2025-14177, CVE-2025-14178, CVE-2025-14180, GHSA-www2-q4fc-65wf
Date: Wed, 31 Dec 2025 15:28:43 +0000
Message-ID: <475115.c3702391777@nixpkgs.nixlore.dev>
In-Reply-To: <475115@nixpkgs.nixlore.dev>
References: <475115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475115#issuecomment-3702391777
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this may have broken pcov.

```
nix build .#php84Extensions.pcov
error: Cannot build '/nix/store/wnbh0176j9hx250rizgllmll17z3x7q1-php-pcov-1.0.12.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/7hqi3819gnqfy0k26pf2zf71rdxaqmi7-php-pcov-1.0.12
       Last 10 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/ync4d3cmvr058bbqc72kn3nnvjb5zhw1-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/i1kl40mpb93a6rxfgm3bbph2bp485jqk-7d764c7c2555e8287351961d72be3ebec4d8743f.patch
       > patching file pcov.c
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file pcov.c.rej
       For full logs, run:
         nix log /nix/store/wnbh0176j9hx250rizgllmll17z3x7q1-php-pcov-1.0.12.drv
```

pcov wouldn't build for me on b56932f9244e9385edf27ba7f6e1c0af3304adc1 [due to a mismatched hash](https://instance-20251227-2125.tail5ca7.ts.net/srcbot/logs/473846/paratest.composerVendor.log), but I think it could apply that hunk.

The patch is this:
```
--- a/pcov.c
+++ b/pcov.c
@@ -137,7 +137,11 @@
                                ZSTR_VAL(filename), ZSTR_LEN(filename),
 #endif
                                &match, NULL,
+#if PHP_VERSION_ID >= 80400
+                               false, 0, 0);
+#else
                                0, 0, 0, 0);
+#endif

                        if (zend_is_true(&match)) {
                                zend_hash_add_empty_element(
```

And the new pcov.c has:

```
                                &match, NULL,
#if PHP_VERSION_ID >= 80400
                                false, 0, 0);
#else
                                0, 0, 0, 0);
#endif
```

So I don't think we need this patch anymore. I'm going to open a PR to drop it.
