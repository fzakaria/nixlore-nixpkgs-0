From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pnpmBuildHook: Fix pnpmFlags location, clarify argument segmentation
Date: Sun, 09 Aug 2026 21:37:02 +0000
Message-ID: <550875.c5233967160@nixpkgs.nixlore.dev>
In-Reply-To: <550875@nixpkgs.nixlore.dev>
References: <550875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550875#issuecomment-5233967160
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin packages failed:

* freetube: [failing on hydra](https://hydra.nixos.org/job/nixpkgs/unstable/freetube.aarch64-darwin)
* filebrowser: the frontend is the part the uses the hook, and it built successfully. The part that failed was a test that tried binding a port in the Go package. 
```
2026-08-09T19:36:11.8334500Z filebrowser> --- FAIL: TestTusMultiChunkUpload (0.01s)
2026-08-09T19:36:11.8388500Z filebrowser> panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered, repanicked]
2026-08-09T19:36:11.8389760Z filebrowser> 
```
* tests.config-nix-unit: #550879
