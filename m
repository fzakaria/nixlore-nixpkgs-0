From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xla: add aarch64-darwin support
Date: Sat, 28 Feb 2026 18:42:16 +0000
Message-ID: <492814.c3977560041@nixpkgs.nixlore.dev>
In-Reply-To: <492814@nixpkgs.nixlore.dev>
References: <492814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492814#issuecomment-3977560041
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @GaetanLepage ! I'm seeing

   ```
   $ diff /tmp/xla-deps-mine/external/local_config_xcode/BUILD
   /tmp/xla-deps-gaetan2/external/local_config_xcode/BUILD
   4c4
   < # Error: Generating xcode-locator-bin failed.  return code 127, stderr: env: 'xcrun':
   No such file or directory , stdout:
   ---
   > # Error: Generating xcode-locator-bin failed.  return code 1, stderr: error: tool
   'clang' not found , stdout:
   ```
Added `local_config_xcode` to the `preInstall` removal list and updated the hash. Should be fixed
   now in the latest push. Lmk if this one works for you?
