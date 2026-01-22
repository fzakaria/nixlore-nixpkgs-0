From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: 7772 -> 7815
Date: Thu, 22 Jan 2026 20:47:29 +0000
Message-ID: <482721.c3786620591@nixpkgs.nixlore.dev>
In-Reply-To: <482721@nixpkgs.nixlore.dev>
References: <482721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482721#issuecomment-3786620591
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron did it build for you?

I get:
```
error: Cannot build '/nix/store/csbkwrhy624g7xi8j34v4cb34p1sgdc0-python3.13-mlx-lm-0.30.2.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/8v04lcc7kwb7qmx17f28s52p0i8vpvxi-python3.13-mlx-lm-0.30.2
         /nix/store/qm69rk5wa0zk7m6m9jcmpq1ijwbyy35l-python3.13-mlx-lm-0.30.2-dist
       Last 25 log lines:
       > plugins: hypothesis-6.145.1, anyio-4.12.1
       > collected 108 items / 1 error / 22 deselected / 86 selected                    
       >
       > ==================================== ERRORS ====================================
       > ___________________ ERROR collecting tests/test_evaluate.py ____________________
       > tests/test_evaluate.py:8: in <module>
       >     from mlx_lm.evaluate import MLXLM
       > mlx_lm/evaluate.py:23: in <module>
       >     from lm_eval.models import huggingface
       > /nix/store/d0pgzq01d24md22y2k439f2xggljplg4-python3.13-lm-eval-0.4.9.1/lib/python3.13/site-packages/lm_eval/models/__init__.py:1: in <module>
       >     from . import (
       > /nix/store/d0pgzq01d24md22y2k439f2xggljplg4-python3.13-lm-eval-0.4.9.1/lib/python3.13/site-packages/lm_eval/models/anthropic_llms.py:10: in <module>
       >     from lm_eval.models.openai_completions import LocalCompletionsAPI
       > /nix/store/d0pgzq01d24md22y2k439f2xggljplg4-python3.13-lm-eval-0.4.9.1/lib/python3.13/site-packages/lm_eval/models/openai_completions.py:8: in <module>
       >     from lm_eval.models.api_models import TemplateAPI
       > /nix/store/d0pgzq01d24md22y2k439f2xggljplg4-python3.13-lm-eval-0.4.9.1/lib/python3.13/site-packages/lm_eval/models/api_models.py:104: in <module>
       >     class TemplateAPI(TemplateLM):
       > /nix/store/d0pgzq01d24md22y2k439f2xggljplg4-python3.13-lm-eval-0.4.9.1/lib/python3.13/site-packages/lm_eval/models/api_models.py:451: in TemplateAPI
       >     session: ClientSession,
       >              ^^^^^^^^^^^^^
       > E   NameError: name 'ClientSession' is not defined
       > =========================== short test summary info ============================
       > ERROR tests/test_evaluate.py - NameError: name 'ClientSession' is not defined
       > !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
       > ======================= 22 deselected, 1 error in 10.16s =======================
       For full logs, run:
         nix log /nix/store/csbkwrhy624g7xi8j34v4cb34p1sgdc0-python3.13-mlx-lm-0.30.2.drv
```
