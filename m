From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] samtools: 1.22.1 -> 1.23.1; htslib: 1.22 -> 1.23.1; bcftools: 1.22 -> 1.23.1
Date: Wed, 13 May 2026 18:49:50 +0000
Message-ID: <514848.r4284495298@nixpkgs.nixlore.dev>
In-Reply-To: <514848@nixpkgs.nixlore.dev>
References: <514848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514848#pullrequestreview-4284495298
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Failure on `darwin` seems to be a sandboxing issue. It builds fine on native `x86_64-darwin` with sandboxing disabled. I don't think this is blocking the update.

nixpkgs-review
## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514848`
Commit: [`1424afc4dd0f2843bf16b2d672811d197267a785`](https://github.com/NixOS/nixpkgs/commit/1424afc4dd0f2843bf16b2d672811d197267a785) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1424afc4dd0f2843bf16b2d672811d197267a785..pull/514848/head))
Merge: [`b8ddb12c528f636a759d99ea7d8b61efcdcc4028`](https://github.com/NixOS/nixpkgs/commit/b8ddb12c528f636a759d99ea7d8b61efcdcc4028)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/25815007348

---
### `x86_64-linux`

  :x: 11 packages failed to build:

- perlPackages.BioDBHTS (perl5Packages.BioDBHTS)
- perlPackages.BioDBHTS.devdoc (perl5Packages.BioDBHTS.devdoc)
- python313Packages.cnvkit
- python313Packages.cnvkit.dist
- python313Packages.pyfaidx
- python313Packages.pyfaidx.dist
- python314Packages.cnvkit
- python314Packages.cnvkit.dist
- python314Packages.pyfaidx
- python314Packages.pyfaidx.dist
- vep

  :white_check_mark: 25 packages built:

- angsd
- bcftools
- deeptools
- deeptools.dist
- delly
- hap-py
- htslib
- mosdepth
- octopus-caller
- python313Packages.htseq
- python313Packages.htseq.dist
- python313Packages.pysam
- python313Packages.pysam.dist
- python313Packages.pywfa
- python313Packages.pywfa.dist
- python314Packages.htseq
- python314Packages.htseq.dist
- python314Packages.pysam
- python314Packages.pysam.dist
- python314Packages.pywfa
- python314Packages.pywfa.dist
- salmon
- samtools
- tiddit
- tiddit.dist

---

Error logs: `x86_64-linux`

perlPackages.BioDBHTS
<pre>t/08bamwrite.t ... 1/22

t/08bamwrite.t ... ok
t/09sam.t ........
t/09sam.t ........ 1/?

t/09sam.t ........ ok
t/10leak.t .......

t/10leak.t ....... skipped: require Test::LeakTrace

Test Summary Report
-------------------
t/05vcf.t      (Wstat: 3584 (exited 14) Tests: 177 Failed: 14)
  Failed tests:  45, 48, 63, 66, 70, 74, 76, 126, 129, 144
                147, 151, 155, 157
  Non-zero exit status: 14
Files=11, Tests=979, 17 wallclock secs ( 0.12 usr  0.06 sys +  7.17 cusr  1.37 csys =  8.72 CPU)
Result: FAIL
Failed 1/11 test programs. 14/979 subtests failed.</pre>

python313Packages.pyfaidx
<pre>patching script interpreter paths in /nix/store/lhqzvcaz3mi6097qdnj6srp2kb4dv8cn-python3.13-pyfaidx-0.9.0.3-dist
Rewriting #!/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13 to #!/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12
wrapping `/nix/store/346bc6zy402hz8djdy79h95xqfkhf450-python3.13-pyfaidx-0.9.0.3/bin/faidx&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pyfaidx
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
[bgzip] No such file or directory: tests/data/genes.fasta</pre>

python314Packages.pyfaidx
<pre>patching script interpreter paths in /nix/store/8lpl8iaa1zq24h3446434wf1nx0lmxm9-python3.14-pyfaidx-0.9.0.3-dist
Rewriting #!/nix/store/cgk2ykijyaadc1687r0w4psf8pi1fdyc-python3-3.14.3/bin/python3.14 to #!/nix/store/cgk2ykijyaadc1687r0w4psf8pi1fdyc-python3-3.14.3
wrapping `/nix/store/9jmj89f09cc3w0dw04bnc51qn40ph9ki-python3.14-pyfaidx-0.9.0.3/bin/faidx&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pyfaidx
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
[bgzip] No such file or directory: tests/data/genes.fasta</pre>

---
### `aarch64-linux`

  :x: 11 packages failed to build:

- perlPackages.BioDBHTS (perl5Packages.BioDBHTS)
- perlPackages.BioDBHTS.devdoc (perl5Packages.BioDBHTS.devdoc)
- python313Packages.cnvkit
- python313Packages.cnvkit.dist
- python313Packages.pyfaidx
- python313Packages.pyfaidx.dist
- python314Packages.cnvkit
- python314Packages.cnvkit.dist
- python314Packages.pyfaidx
- python314Packages.pyfaidx.dist
- vep

  :white_check_mark: 21 packages built:

- angsd
- bcftools
- deeptools
- deeptools.dist
- delly
- htslib
- mosdepth
- python313Packages.htseq
- python313Packages.htseq.dist
- python313Packages.pysam
- python313Packages.pysam.dist
- python313Packages.pywfa
- python313Packages.pywfa.dist
- python314Packages.htseq
- python314Packages.htseq.dist
- python314Packages.pysam
- python314Packages.pysam.dist
- python314Packages.pywfa
- python314Packages.pywfa.dist
- salmon
- samtools

---

Error logs: `aarch64-linux`

perlPackages.BioDBHTS
<pre>t/08bamwrite.t ... 1/22

t/08bamwrite.t ... ok
t/09sam.t ........
t/09sam.t ........ 1/?

t/09sam.t ........ ok
t/10leak.t .......

t/10leak.t ....... skipped: require Test::LeakTrace

Test Summary Report
-------------------
t/05vcf.t      (Wstat: 3584 (exited 14) Tests: 177 Failed: 14)
  Failed tests:  45, 48, 63, 66, 70, 74, 76, 126, 129, 144
                147, 151, 155, 157
  Non-zero exit status: 14
Files=11, Tests=979, 11 wallclock secs ( 0.07 usr  0.05 sys +  3.96 cusr  0.97 csys =  5.05 CPU)
Result: FAIL
Failed 1/11 test programs. 14/979 subtests failed.</pre>

python313Packages.pyfaidx
<pre>patching script interpreter paths in /nix/store/fy3arc0dyqsfckqjdlzm7i4qc6j1spmp-python3.13-pyfaidx-0.9.0.3-dist
Rewriting #!/nix/store/36mns0lq3c2zgky08rsq0xvamfzglzvj-python3-3.13.12/bin/python3.13 to #!/nix/store/36mns0lq3c2zgky08rsq0xvamfzglzvj-python3-3.13.12
wrapping `/nix/store/idcny3x3ijaa36qllkap248ng2ndkj0f-python3.13-pyfaidx-0.9.0.3/bin/faidx&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pyfaidx
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
[bgzip] No such file or directory: tests/data/genes.fasta</pre>

python314Packages.pyfaidx
<pre>patching script interpreter paths in /nix/store/ysm9lrbdck0dn334z9m5zxx6rxzkvhhd-python3.14-pyfaidx-0.9.0.3-dist
Rewriting #!/nix/store/813mwq39h8kq26zl587zy4i5q6084xy9-python3-3.14.3/bin/python3.14 to #!/nix/store/813mwq39h8kq26zl587zy4i5q6084xy9-python3-3.14.3
wrapping `/nix/store/hypgw69mp6pqib2v99vqya0mwgfjc2m5-python3.14-pyfaidx-0.9.0.3/bin/faidx&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pyfaidx
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
[bgzip] No such file or directory: tests/data/genes.fasta</pre>

---
### `x86_64-darwin` (sandbox = false)

  :x: 10 packages failed to build:

- perlPackages.BioDBHTS (perl5Packages.BioDBHTS)
- perlPackages.BioDBHTS.devdoc (perl5Packages.BioDBHTS.devdoc)
- python313Packages.cnvkit
- python313Packages.cnvkit.dist
- python313Packages.pyfaidx
- python313Packages.pyfaidx.dist
- python314Packages.cnvkit
- python314Packages.cnvkit.dist
- python314Packages.pyfaidx
- python314Packages.pyfaidx.dist

  :white_check_mark: 22 packages built:

- angsd
- bcftools
- delly
- grenedalf
- htslib
- octopus-caller
- python313Packages.htseq
- python313Packages.htseq.dist
- python313Packages.pysam
- python313Packages.pysam.dist
- python313Packages.pywfa
- python313Packages.pywfa.dist
- python314Packages.htseq
- python314Packages.htseq.dist
- python314Packages.pysam
- python314Packages.pysam.dist
- python314Packages.pywfa
- python314Packages.pywfa.dist
- salmon
- samtools
- tiddit
- tiddit.dist

---

Error logs: `x86_64-darwin`

perlPackages.BioDBHTS
<pre>t/08bamwrite.t ... 1/22

t/08bamwrite.t ... ok
t/09sam.t ........
t/09sam.t ........ 1/?

t/09sam.t ........ ok
t/10leak.t .......

t/10leak.t ....... skipped: require Test::LeakTrace

Test Summary Report
-------------------
t/05vcf.t      (Wstat: 3584 (exited 14) Tests: 177 Failed: 14)
  Failed tests:  45, 48, 63, 66, 70, 74, 76, 126, 129, 144
                147, 151, 155, 157
  Non-zero exit status: 14
Files=11, Tests=979, 35 wallclock secs ( 0.31 usr  0.10 sys + 14.33 cusr  2.54 csys = 17.28 CPU)
Result: FAIL
Failed 1/11 test programs. 14/979 subtests failed.</pre>

python313Packages.pyfaidx
<pre>patching script interpreter paths in /nix/store/i2rk83735z3dii6aw0h48dbxkq9vy711-python3.13-pyfaidx-0.9.0.3-dist
Rewriting #!/nix/store/mgd8qy2z9xj5y7lkrfw1zw2l6adanc1d-python3-3.13.12/bin/python3.13 to #!/nix/store/mgd8qy2z9xj5y7lkrfw1zw2l6adanc1d-python3-3.13.12
wrapping `/nix/store/v0ry4gfij86zpiywahxqa4ij2zj5v6rx-python3.13-pyfaidx-0.9.0.3/bin/faidx&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pyfaidx
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
[bgzip] No such file or directory: tests/data/genes.fasta</pre>

python314Packages.pyfaidx
<pre>patching script interpreter paths in /nix/store/a9msnh6c421n53nap8s9b1sp38br3jn5-python3.14-pyfaidx-0.9.0.3-dist
Rewriting #!/nix/store/9fbffrjs4wd3cy9ami06bdzvdh2fzkgk-python3-3.14.3/bin/python3.14 to #!/nix/store/9fbffrjs4wd3cy9ami06bdzvdh2fzkgk-python3-3.14.3
wrapping `/nix/store/9wmfqrxxi86z0xrpscfmjvh950pbrxg9-python3.14-pyfaidx-0.9.0.3/bin/faidx&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pyfaidx
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
[bgzip] No such file or directory: tests/data/genes.fasta</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 10 packages failed to build:

- perlPackages.BioDBHTS (perl5Packages.BioDBHTS)
- perlPackages.BioDBHTS.devdoc (perl5Packages.BioDBHTS.devdoc)
- python313Packages.cnvkit
- python313Packages.cnvkit.dist
- python313Packages.pyfaidx
- python313Packages.pyfaidx.dist
- python314Packages.cnvkit
- python314Packages.cnvkit.dist
- python314Packages.pyfaidx
- python314Packages.pyfaidx.dist

  :white_check_mark: 21 packages built:

- angsd
- bcftools
- deeptools
- deeptools.dist
- delly
- grenedalf
- htslib
- python313Packages.htseq
- python313Packages.htseq.dist
- python313Packages.pysam
- python313Packages.pysam.dist
- python313Packages.pywfa
- python313Packages.pywfa.dist
- python314Packages.htseq
- python314Packages.htseq.dist
- python314Packages.pysam
- python314Packages.pysam.dist
- python314Packages.pywfa
- python314Packages.pywfa.dist
- salmon
- samtools

---

Error logs: `aarch64-darwin`

perlPackages.BioDBHTS
<pre>t/08bamwrite.t ... 1/22

t/08bamwrite.t ... ok
t/09sam.t ........
t/09sam.t ........ 1/?

t/09sam.t ........ ok
t/10leak.t .......

t/10leak.t ....... skipped: require Test::LeakTrace

Test Summary Report
-------------------
t/05vcf.t      (Wstat: 3584 (exited 14) Tests: 177 Failed: 14)
  Failed tests:  45, 48, 63, 66, 70, 74, 76, 126, 129, 144
                147, 151, 155, 157
  Non-zero exit status: 14
Files=11, Tests=979, 13 wallclock secs ( 0.10 usr  0.07 sys +  4.25 cusr  1.92 csys =  6.34 CPU)
Result: FAIL
Failed 1/11 test programs. 14/979 subtests failed.</pre>

python313Packages.pyfaidx
<pre>patching script interpreter paths in /nix/store/f56m67rfq0rcrq1gg1f5qa6as20k2awn-python3.13-pyfaidx-0.9.0.3-dist
Rewriting #!/nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12/bin/python3.13 to #!/nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12
wrapping `/nix/store/ia6hga50r0n5mxrri14gm6ca9d7rsklr-python3.13-pyfaidx-0.9.0.3/bin/faidx&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pyfaidx
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
[bgzip] No such file or directory: tests/data/genes.fasta</pre>

python314Packages.pyfaidx
<pre>patching script interpreter paths in /nix/store/3jn17s561aqbad8fa5hpxly1v82sbxyl-python3.14-pyfaidx-0.9.0.3-dist
Rewriting #!/nix/store/4bnf42zl2pw977ryf95g851iz7spd9zc-python3-3.14.3/bin/python3.14 to #!/nix/store/4bnf42zl2pw977ryf95g851iz7spd9zc-python3-3.14.3
wrapping `/nix/store/vk9hh9rh1b5fniinvj0wxnv332jgx802-python3.14-pyfaidx-0.9.0.3/bin/faidx&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pyfaidx
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
[bgzip] No such file or directory: tests/data/genes.fasta</pre>

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
