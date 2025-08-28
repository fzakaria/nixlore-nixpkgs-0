From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.7.1 -> 2.8.0
Date: Thu, 28 Aug 2025 17:59:38 +0000
Message-ID: <431973.c3234438961@nixpkgs.nixlore.dev>
In-Reply-To: <431973@nixpkgs.nixlore.dev>
References: <431973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431973#issuecomment-3234438961
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't work out how this is breaking python312Packages.depyf with:
It's *only* the 3.12 depyf that has this openssl error.

```
python3.12-depyf> =========================== short test summary info ============================
python3.12-depyf> ERROR tests/test_pytorch/test_export.py - torch._inductor.exc.InductorError: FileNotFoundError: [Errno 2] No such file or directory: 'openssl'
python3.12-depyf> 
python3.12-depyf> Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you're reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS="+dynamo"
python3.12-depyf> ERROR tests/test_pytorch/test_logging.py - torch._inductor.exc.InductorError: FileNotFoundError: [Errno 2] No such file or directory: 'openssl'
python3.12-depyf> 
python3.12-depyf> Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you're reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS="+dynamo"
python3.12-depyf> ERROR tests/test_pytorch/test_simple_graph.py - torch._inductor.exc.InductorError: FileNotFoundError: [Errno 2] No such file or directory: 'openssl'
python3.12-depyf> 
python3.12-depyf> Set TORCHDYNAMO_VERBOSE=1 for the internal stack trace (please do this especially if you're reporting a bug to PyTorch). For even more developer context, set TORCH_LOGS="+dynamo"
python3.12-depyf> !!!!!!!!!!!!!!!!!!! Interrupted: 3 errors during collection !!!!!!!!!!!!!!!!!!!!
python3.12-depyf> ======================= 27 warnings, 3 errors in 17.94s ========================
```
