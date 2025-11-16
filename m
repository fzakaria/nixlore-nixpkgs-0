From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 20.0.0 -> 22.0.0, python3Packages.pyarrow: 20.0.0 -> 22.0.0
Date: Sun, 16 Nov 2025 14:42:01 +0000
Message-ID: <426611.c3538821529@nixpkgs.nixlore.dev>
In-Reply-To: <426611@nixpkgs.nixlore.dev>
References: <426611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426611#issuecomment-3538821529
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks streamlit due to violating their version constraint.
```
       > Checking runtime dependencies for streamlit-1.51.0-py3-none-any.whl
       >   - pyarrow<22,>=7.0 not satisfied by version 22.0.0
       For full logs, run:
             nix log /nix/store/k04ljccdki883p26grabl5rhm2917iwl-python3.13-streamlit-1.51.0.drv
```
Potentially also iceberg-python.
```
       > E       AssertionError: assert 'locations: m...itude: double' == 'locations: m...itude: double'
       > E         
       > E         Skipping 214 identical leading characters in diff, use -v to show
       > E         - t null, altitude: double> not null> not null
       > E         + t null, al (... 25 chars omitted) not null
       > E                 child 0, key: string not null
       > E                 child 1, value: struct<latitude: double not null, longitude: double not null, altitude: double> not null
       > E                     child 0, latitude: double not null...
       > E         
       > E         ...Full output truncated (2 lines hidden), use '-vv' to show
       >
       > tests/io/test_pyarrow.py:1539: AssertionError
       > =========================== short test summary info ============================
       > FAILED tests/io/test_pyarrow.py::test_projection_maps_of_structs - AssertionError: assert 'locations: m...itude: double' == 'locations: m...it...
       > ===== 1 failed, 2978 passed, 4 skipped, 93 deselected in 95.16s (0:01:35) ======
       For full logs, run 'nix log /nix/store/gxc6zwy4h0ks71k42aj0qc8qqb23ibhi-python3.13-iceberg-python-0.10.0.drv'.
```
