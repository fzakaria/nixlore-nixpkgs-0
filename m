From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sgx-psw: 2.25 -> 2.27; sgx-azure-dcap-client: 1.12.3 -> 1.13.0-pre0; nixos/aesmd: unbreak; sgx-sdk: drop
Date: Mon, 23 Mar 2026 00:33:29 +0000
Message-ID: <489368.c4107327824@nixpkgs.nixlore.dev>
In-Reply-To: <489368@nixpkgs.nixlore.dev>
References: <489368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489368#issuecomment-4107327824
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 489368 --additional-package nixosTests.aesmd`
Commit: `c889d50b44ee792a6ca9c34b12d5e1b4fc74b993`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- nixosTests.aesmd
- sgx-psw

  :white_check_mark: 1 package built:

- sgx-azure-dcap-client

---

Error logs: `x86_64-linux`

sgx-psw
<pre>In file included from /nix/store/m6q48f6svqnfbvyqkis60a6vw5ww0v57-protobuf-34.0/include/google/protobuf/generated_message_tctable_decl.h:24,
                 from ../../../psw/ae/aesm_service/source/core/ipc/messages.pb.h:24,
                 from ../../../psw/ae/aesm_service/source/core/ipc/IAEMessage.h:41,
                 from ../../../psw/ae/aesm_service/source/core/ipc/AEGetQuoteResponse.cpp:38:
/nix/store/m6q48f6svqnfbvyqkis60a6vw5ww0v57-protobuf-34.0/include/google/protobuf/message_lite.h:771:44: note: declared here
  771 |   PROTOBUF_FUTURE_ADD_EARLY_NODISCARD bool SerializeToArray(void* data,
      |                                            ^~~~~~~~~~~~~~~~
../../../psw/ae/aesm_service/source/core/ipc/AEGetQuoteResponse.cpp: In member function &#x27;virtual bool AEGetQuoteResponse::inflateWithMessage(AEMessage*)&#x27;:
../../../psw/ae/aesm_service/source/core/ipc/AEGetQuoteResponse.cpp:107:23: error: ignoring return value of &#x27;bool google::protobuf::MessageLite::ParseFromArray(const void*, int)&#x27;, declared with attribute &#x27;nodiscard&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Werror=unused-result8;;]
  107 |     msg.ParseFromArray(message-&gt;data, message-&gt;size);
      |     ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/m6q48f6svqnfbvyqkis60a6vw5ww0v57-protobuf-34.0/include/google/protobuf/message_lite.h:695:3: note: declared here
  695 |   ParseFromArray(const void* data, int size);
      |   ^~~~~~~~~~~~~~
cc1plus: all warnings being treated as errors
make[2]: *** [Makefile:154: AEGetQuoteResponse.o] Error 1
make[2]: Leaving directory &#x27;/build/source/psw/uae_service/linux&#x27;
make[1]: *** [Makefile:49: uae_service] Error 2
make[1]: Leaving directory &#x27;/build/source/psw&#x27;
make: *** [Makefile:66: psw] Error 2</pre>
