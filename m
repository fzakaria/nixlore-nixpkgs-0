From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: images above ~200k px are dropped in the nixpkgs build ("could not be decoded")
Date: Thu, 12 Nov 2026 13:45:11 +0000
Message-ID: <587126.c6825308272@nixpkgs.nixlore.dev>
In-Reply-To: <587126@nixpkgs.nixlore.dev>
References: <587126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587126#issuecomment-6825308272
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't reproduce this on the exact pinned build (`f9a75f41`, opencode 2.2.5).

With a mock OpenAI-compatible provider that makes the model call `read`, the 480x400, 480x500, 448x560, and 480x600 PNGs all reached the provider with the image attached and no omission. 1440x1800 also works. A 3000x2000 image was resized by Photon: the base64 went from about 323k characters to about 123k, so the worker and wasm are loading and resizing. No `photon worker unavailable` warnings.

The `import("/$bunfs/root/chunk-*.js", { with: { type: "file" } })` code in the report is from 1.14.48 (#27109), not 2.2.5. In 2.2.5, Photon runs in a worker (`packages/cli/src/photon-worker.ts`) and falls back to in-process. If the worker or wasm is missing, `ResizerUnavailableError` passes the image through unchanged; it does not produce an omission. `[1 image omitted: could not be decoded.]` is `Image.DecodeError`, which means Photon loaded and rejected the image bytes. `--single` only filters build targets in `packages/cli/script/build.ts`; it doesn't change the entrypoints or `splitting: true`.

Can you attach the failing PNG, `opencode --version`, and the `--print-logs --log-level debug` output? Please retest on 2.2.6 from master too, though the image code is unchanged between 2.2.5 and 2.2.6.
