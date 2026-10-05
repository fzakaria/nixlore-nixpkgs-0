From: "2youg1" <2youg1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] sprawling: init at 0.0.9-Alpha-261004
Date: Mon, 05 Oct 2026 12:35:49 +0000
Message-ID: <570496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570496
X-GitHub-Login: 2youg1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Add `sprawling` 0.0.9-Alpha-261004 for x86_64 Linux and add `_2youg1` as its maintainer. The package installs the upstream static musl release, including the embedded browser client, skills and license, and declares `binaryNativeCode` provenance. It supplies a runtime version test and uses the generic `nix-update-script` with `--version=unstable` so the project's Alpha releases participate in updates.

This proposal packages an existing release. The project's source flake separately builds the full Rust and Bun application with its committed dependency locks. It requires the Rust toolchain declared upstream; the pinned nixpkgs source builder currently supplies 1.98.1 while that declaration is 1.99.0. The source flake also generates its Bun dependency expression during evaluation, whereas nixpkgs requires evaluation without import from derivation. The binary package avoids changing the upstream compiler or dependency pins and has no import from derivation.

[Candidate validation run 37305133700](https://github.com/2youg1/sprawling-agents/actions/runs/37305133700) passes the IFD-disabled build, actual preceding-release Alpha update, package runtime version test, nixfmt, and twenty installed machine acceptance checks including real served client assets, shipped skills, work and history recovery. That run checks the initial candidate at commit6404f2f0971b85f5f854ab98cc9ce964dcc710d8. The current follow-up enables `strictDeps` and `__structuredAttrs` as required by the upstream new-package check. [Validation run 37312028199](https://github.com/2youg1/sprawling-agents/actions/runs/37312028199) passes the same build, updater, runtime version, formatting and twenty installed machine checks on the exact submitted package at commit f3f950dc7c00fc09813e508b163da5bee121bc1c. The downloaded candidate bytes match the submitted package and both artifact digests match GitHub metadata. Visual and real-provider checklist rows remain unchecked. Successful package tests do not establish merge or channel availability.

## 变更说明

新增 x86_64 Linux 的 `sprawling` 0.0.9-Alpha-261004 包，并登记 `_2youg1` 为 maintainer。该包安装现有上游静态 musl 发行件，包括嵌入浏览器客户端、skills 与许可证，来源明确标记为 `binaryNativeCode`。包提供实际运行的版本测试，并使用通用 `nix-update-script` 的 `--version=unstable` 参数，让项目的 Alpha 发行参与更新。

本提案打包已存在的发行版本。项目源码 flake 另行按已提交的依赖锁构建完整 Rust 与 Bun 应用，使用上游声明的 Rust 工具链；当前钉住的 nixpkgs 源码 builder 提供 1.98.1，而上游声明为 1.99.0。源码 flake 还在求值时生成 Bun 依赖表达式，nixpkgs 则要求求值不使用 import from derivation。此次二进制包装不修改上游编译器或依赖 pin，也不使用 import from derivation。

[候选验证 37305133700](https://github.com/2youg1/sprawling-agents/actions/runs/37305133700) 通过 IFD 禁用构建、从真实前一发行到 Alpha 的更新、包实际运行版本测试、nixfmt，以及二十项安装后机器验收，包括真实客户端资源服务、随包 skills、工作与历史恢复。该次验收对应最初候选 commit6404f2f0971b85f5f854ab98cc9ce964dcc710d8。当前跟进按上游新包检查要求启用 `strictDeps` 与 `__structuredAttrs`。[复验 37312028199](https://github.com/2youg1/sprawling-agents/actions/runs/37312028199) 在精确提交 commit f3f950dc7c00fc09813e508b163da5bee121bc1c 的包上通过同样的构建、更新器、实际运行版本、格式和二十项安装后机器检查。下载候选与提交包逐字节一致，两份产物摘要均与 GitHub 元数据一致。视觉与真实 provider 清单行仍未勾选。成功的包测试不代表合并或渠道可用。

## Things done / 验证

- [x] Built on x86_64-linux with sandboxing / 在启用沙箱的 x86_64-linux 上构建
- [x] Runtime `tests.version` / 实际运行 `tests.version`
- [x] Generic updater from an actual previous release to the actual Alpha release / 通用更新器从真实前一版本更新到真实 Alpha 版本
- [x] Installed full application, real served client and skills acceptance / 安装后完整应用、真实客户端服务与 skills 验收
- [x] Independent candidate review of the exact submitted bytes / 已独立审查实际提交的精确字节
- [x] Fits the package and maintainer contribution format / 遵循包与 maintainer 提交格式

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570496
base-commit: dad95eafd1c9a7c1d33fa2972b1a7f43fd2e13cf
