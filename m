From: "Brensom" <Brensom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] text-embeddings-inference: init at 1.8.3
Date: Sun, 11 Jan 2026 10:14:39 +0000
Message-ID: <478974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478974
X-GitHub-Login: Brensom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds [Text Embeddings Inference (TEI)](https://github.com/huggingface/text-embeddings-inference) - a high-performance inference solution for text embeddings and sequence classification models from Hugging Face.

TEI provides optimized serving of popular embedding models (BERT, RoBERTa, XLM-RoBERTa, JinaBERT, etc.) with features like:
- Dynamic batching and optimized transformers code using Flash Attention
- Multiple backends (CUDA, ONNX, Metal for Apple Silicon)
- gRPC and REST APIs
- Support for re-rankers and sequence classification models
- Production-ready features (OpenTelemetry tracing, Prometheus metrics)

This is particularly useful for RAG pipelines, semantic search, and other ML applications requiring efficient embedding generation.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests)
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - [ ] Tested compilation of all packages that depend on this change
  - [x] Tested basic functionality of binary files (verified `text-embeddings-router --help` executes)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)
- [ ] Nixpkgs release notes update: N/A (new package)
- [ ] NixOS release notes update: N/A (new package)

## Testing instructions

To test this package:
```bash
nix-build -A text-embeddings-inference
./result/bin/text-embeddings-router --help
```

For runtime testing, you can run the server (requires model download):
```bash
export MODEL=Qwen/Qwen3-Embedding-0.6B
./result/bin/text-embeddings-router --model-id $MODEL --port 8080
```

## Additional context

This is a new package addition. The derivation builds the Rust-based binary from source using the GitHub release tag v1.8.3. The package is placed in `pkgs/by-name/te/text-embeddings-inference/` following the new Nixpkgs structure.

cc @NixOS/nix-formatting for new package review

---
GitHub: https://github.com/NixOS/nixpkgs/pull/478974
base-commit: e2602a299d97dae8d25719363910574282bfcb0e
