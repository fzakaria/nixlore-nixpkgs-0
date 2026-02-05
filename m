From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frigate 0.17.0-beta2
Date: Thu, 05 Feb 2026 01:05:26 +0000
Message-ID: <483174.c3850521279@nixpkgs.nixlore.dev>
In-Reply-To: <483174@nixpkgs.nixlore.dev>
References: <483174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483174#issuecomment-3850521279
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Onnxruntime introduces our system protobuf library into the Python process and Tensorflow (a binary wheel we consume) introduces its statically linked protobuf version into that same process.

Even though we try to match their version they are not ABI compatible builds of protobuf, so anything can happen once onnxruntime calls into a protobuf function.

Maybe onnxruntime `withFullProtoBuf` could still work, but https://github.com/NixOS/nixpkgs/commit/2f15f55753f058c659043de771c21176ae4d6fa4 marked it broken.
