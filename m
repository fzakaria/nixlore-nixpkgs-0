From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: 8.12.12 -> 8.12.21
Date: Fri, 22 May 2026 16:15:32 +0000
Message-ID: <522452.c4520478152@nixpkgs.nixlore.dev>
In-Reply-To: <522452@nixpkgs.nixlore.dev>
References: <522452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522452#issuecomment-4520478152
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### What did they change?
(Linux only)
Extracting and diff-ing two tar tarballs, 4 files were touched.
```
% diff -r k95hlsbxaxjy1h7737mwr17ayxzmhkvs-1password-8.12.21.x64 wvcmdvgjy8myi99996bf53cpy2k1l07z-1password-8.12.21.x64
   Binary files k95hlsbxaxjy1h7737mwr17ayxzmhkvs-1password-8.12.21.x64/1Password-BrowserSupport and wvcmdvgjy8myi99996bf53cpy2k1l07z-1password-8.12.21.x64/1Password-BrowserSupport differ
   Binary files k95hlsbxaxjy1h7737mwr17ayxzmhkvs-1password-8.12.21.x64/libop_sdk_lib_core.so and wvcmdvgjy8myi99996bf53cpy2k1l07z-1password-8.12.21.x64/libop_sdk_lib_core.so differ
   Binary files k95hlsbxaxjy1h7737mwr17ayxzmhkvs-1password-8.12.21.x64/resources/app.asar and wvcmdvgjy8myi99996bf53cpy2k1l07z-1password-8.12.21.x64/resources/app.asar differ
   Binary files k95hlsbxaxjy1h7737mwr17ayxzmhkvs-1password-8.12.21.x64/resources/app.asar.unpacked/index.node and wvcmdvgjy8myi99996bf53cpy2k1l07z-1password-8.12.21.x64/resources/app.asar.unpacked/index.node differ
```

I started with `1PasswordBrowserSupport`.
`vbindiff` showed a ton of changes, including GNU build id (well, that's expected) but I'm more interested in the `.text` section changes. 
There are only 2 bytes of difference and it's the same instruction, in two places (offsets 0x23e012 and 0x245185) with a 1-bit change in the source operand. 

```
   * wvcmd... (old): c7 84 24 60 15 00 00 [89] 55 d7 04  (movl $0x4d75589...)
   * k95hl... (new): c7 84 24 60 15 00 00 [8a] 55 d7 04  (movl $0x4d7558a...)
```

What are these? Just a single bit increment from `89` to `8a`
```
% echo "$((0x4d75589)) -> $((0x4d7558a))"
81221001 -> 81221002
```

Oh. Version plus 3 digits of build id?... The rest of changes are all in `.data.rel.ro` section, so ~4000 bytes of relocation mess.

I needed to run for a meeting, so I tasked Gemini to do further sniff test for me. Especially the ASAR file. It didn't find anything suspicious.

If you are interested in doing your own investigation, let me know and if you cannot find wvcmdvgjy8myi99996bf53cpy2k1l07z tar ball in your nix store, I will put it somewhere.  


### Gemini's analysis: 

```
✦ Based on a detailed comparison of the two 1Password 8.12.21 packagings, the differences are minimal and indicative of a build-system re-spin rather than a functional update.

  Summary of Findings
  The two versions are almost identical, with only 4 files differing out of the entire package. The core application logic (JavaScript) and the main Electron wrapper are unchanged.

  ┌────────────────────────────────────────┬────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┐
  │ File                                   │ Nature of Change                                                                                                                                                                   │
  ├────────────────────────────────────────┼────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┤
  │ resources/app.asar                     │ Metadata update only. The internal JavaScript/TypeScript code is bit-for-bit identical. The only change is in the archive header to reflect the new hash of the index.node binary. │
  │ resources/app.asar.unpacked/index.node │ Rebuilt binary. This is the Node.js native addon (the Rust core). It has the same size and exported symbols, but a different GNU Build ID.                                         │
  │ libop_sdk_lib_core.so                  │ Rebuilt binary. Shared library used by the app. Similar to index.node, it has the same size and symbols but a new Build ID.                                                        │
  │ 1Password-BrowserSupport               │ Rebuilt binary. Component for browser extension communication. Rebuilt with a new Build ID.                                                                                        │
  └────────────────────────────────────────┴────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┘

  Technical Details
   1. Build Counter Increment: Across all three native binaries, I identified a specific byte change from 0x89 (137) to 0x8A (138). This strongly suggests an internal build or revision counter was incremented.
   2. Binary Consistency: Using nm (symbol comparison) and strings analysis, I confirmed that no new functions or major strings were added. The differences in the binary code are consistent with compiler non-determinism (Build IDs and minor relocation
      shifts) resulting from a fresh build of the same source code.
   3. Identical Wrapper: The main 1password executable, which is the Electron binary responsible for launching the app, is bit-for-bit identical between both versions.
   4. No Packaging Changes: All installation scripts (install.sh, after-install.sh), locales, and UI resources are identical.

  Conclusion
  This repackaging appears to be a maintenance build (e.g., to fix a broken build artifact or a signing issue in the previous attempt) rather than a code update. Since the JavaScript logic is identical, you can expect no behavioral differences between the
  two packagings.

```
