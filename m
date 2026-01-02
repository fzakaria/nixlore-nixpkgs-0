From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: protoc-gen-js
Date: Fri, 02 Jan 2026 16:51:35 +0000
Message-ID: <475586.c3705767850@nixpkgs.nixlore.dev>
In-Reply-To: <475586@nixpkgs.nixlore.dev>
References: <475586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475586#issuecomment-3705767850
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going down the rabbit hole:
- `protoc-gen-js@3.21.4` requires `protobuf@27.1` (_c.f._ https://github.com/protocolbuffers/protobuf-javascript/blob/v3.21.4/MODULE.bazel)
- `protobuf@27.1` requires `abseil-cpp@20230802.0.bcr.1` (_c.f._ https://github.com/protocolbuffers/protobuf/blob/v27.1/MODULE.bazel#L14)
- `abseil-cpp@20230802.0.bcr.1` [predates the introduction of the aforementionned fix](https://github.com/abseil/abseil-cpp/blob/20230802.1/absl/container/internal/container_memory.h)

So it seems to me that it should indeed be enough to patch this transitive dependency managed by `bazel`.
