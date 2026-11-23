From: "neumantm" <neumantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: plantuml (on aarch64-darwin)
Date: Mon, 23 Nov 2026 18:26:50 +0000
Message-ID: <592209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592209
X-GitHub-Login: neumantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

On aarch64-darwin run:

`nix build nixpkgs/619c39f6eac5d1ed6b8f073a9414baf7034b2356#plantuml` 

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
nix build nixpkgs/619c39f6eac5d1ed6b8f073a9414baf7034b2356#plantuml
error: Cannot build '/nix/store/clfqjxfgyqsh0qz84fg3wbcanpasri9p-plantuml-1.2026.10.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/12l8s65gjmdc5r1dmd9164vf233q8hrs-plantuml-1.2026.10
       Last 25 log lines:
       >    - nonreg.svg.ComponentEdgeLabelOrthoTest.skinparam_node_labels_with_ortho_and_nonode_keep_edges_axis_aligned()
       >    - test.vega.VegaTest.testAllPumlFiles()[2][28] [R07.05-error-missing-endchart.puml]
       >    - test.vega.VegaTest.testAllPumlFiles()[16][2] [hello-debug-skipped.puml]
       >    - test.vega.VegaTest.testAllPumlFiles()[62][24] [R07.01-Range_Error1.puml]
       >    - test.vega.VegaTest.testAllPumlFiles()[62][25] [R07.02-Range_Error2.puml]
       >    - test.vega.VegaTest.testAllPumlFiles()[62][34] [R11.01-len_0.puml]
       > ===========================================
       >
       > 4195 tests completed, 6 failed, 18 skipped
       >
       > > Task :test FAILED
       >
       > [Incubating] Problems report is available at: file:///nix/var/nix/builds/nix-65591-784875864/source/build/reports/problems/problems-report.html
       >
       > FAILURE: Build failed with an exception.
       >
       > * What went wrong:
       > Execution failed for task ':test'.
       > > There were failing tests. See the report at: file:///nix/var/nix/builds/nix-65591-784875864/source/build/reports/tests/test/index.html
       >
       > * Try:
       > > Run with --scan to get full insights.
       >
       > BUILD FAILED in 57s
       > 8 actionable tasks: 6 executed, 2 up-to-date
       For full logs, run:
         nix log /nix/store/clfqjxfgyqsh0qz84fg3wbcanpasri9p-plantuml-1.2026.10.drv
```

### Additional context

Relevant part of the test report visible when running `nix log /nix/store/clfqjxfgyqsh0qz84fg3wbcanpasri9p-plantuml-1.2026.10.drv`

```
VegaTest > testAllPumlFiles() > stdlib/azure > azure_iot.puml FAILED
    org.opentest4j.AssertionFailedError at VegaCheckerSvg.java:33

VegaTest > testAllPumlFiles() > stdlib/azure > azure_simple.puml FAILED
    org.opentest4j.AssertionFailedError at VegaCheckerSvg.java:33

VegaTest > testAllPumlFiles() > stdlib/osa2 > example.puml FAILED
    org.opentest4j.AssertionFailedError at VegaCheckerSvg.java:33

VegaTest > testAllPumlFiles() > stdlib2/azure > azure_iot.puml FAILED
    org.opentest4j.AssertionFailedError at VegaCheckerSvg.java:33

VegaTest > testAllPumlFiles() > stdlib2/azure > azure_simple.puml FAILED
    org.opentest4j.AssertionFailedError at VegaCheckerSvg.java:33

VegaTest > testAllPumlFiles() > stdlib2/osa2 > example.puml FAILED
    org.opentest4j.AssertionFailedError at VegaCheckerSvg.java:33

===========================================
 TEST SUMMARY
===========================================
 Total:    4195
 Passed:   4171
 Failed:   6
 Skipped:  18
 Result:   FAILURE
===========================================
 Failed tests:
   - test.vega.VegaTest.testAllPumlFiles()[73][1] [azure_iot.puml]
   - test.vega.VegaTest.testAllPumlFiles()[73][2] [azure_simple.puml]
   - test.vega.VegaTest.testAllPumlFiles()[90][1] [example.puml]
   - test.vega.VegaTest.testAllPumlFiles()[98][1] [azure_iot.puml]
   - test.vega.VegaTest.testAllPumlFiles()[98][2] [azure_simple.puml]
   - test.vega.VegaTest.testAllPumlFiles()[112][2] [example.puml]
===========================================
```

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/4wl97iim84lzgsqh9l62h2ycmiabhlg2-source`

### Notify maintainers

@bjornfor @anthonyroussel

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/592209
