From: "misaka18931" <misaka18931@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.angr: 9.2.193 -> 9.2.197
Date: Thu, 05 Mar 2026 16:56:35 +0000
Message-ID: <487341.c4006412567@nixpkgs.nixlore.dev>
In-Reply-To: <487341@nixpkgs.nixlore.dev>
References: <487341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487341#issuecomment-4006412567
X-GitHub-Login: misaka18931
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The skipped tests are llm integration which we cannot support since we have no `pydantic-ai` in nixpkgs,
and the float addition tests seems to fail because of the change in z3 float-point model, which currently outputs fuzzy results for under-constrained floats:
```
python3.13-angr> tests/factory/test_callable.py:204:
python3.13-angr> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.13-angr>
python3.13-angr> self = <tests.factory.test_callable.TestCallable testMethod=test_manyfloatsum_symbolic_x86_64>
python3.13-angr> arch = 'x86_64'
python3.13-angr>
python3.13-angr>     def run_manyfloatsum_symbolic(self, arch):
python3.13-angr>         global type_cache
python3.13-angr>         if type_cache is None:
python3.13-angr>             with open(os.path.join(bin_location, "tests_src", "manyfloatsum.c")) as fp:
python3.13-angr>                 type_cache = parse_defns(fp.read())
python3.13-angr>
python3.13-angr>         p = angr.Project(os.path.join(test_location, arch, "manyfloatsum"))
python3.13-angr>         function = "sum_doubles"
python3.13-angr>         args = [claripy.FPS(f"arg_{i}", claripy.FSORT_DOUBLE) for i in range(len(type_cache[function].args))]
python3.13-angr>         symbol = p.loader.main_object.get_symbol(function)
python3.13-angr>         assert symbol is not None
python3.13-angr>         addr = symbol.rebased_addr
python3.13-angr>         my_callable = p.factory.callable(addr, prototype=type_cache[function])
python3.13-angr>         result = my_callable(*args)
python3.13-angr>         assert result is not None and result.symbolic
python3.13-angr>
python3.13-angr>         s = claripy.Solver(timeout=15 * 60 * 1000)
python3.13-angr>         for arg in args:
python3.13-angr>             s.add(arg > claripy.FPV(1.0, claripy.FSORT_DOUBLE))  # type: ignore
python3.13-angr>         s.add(result == claripy.FPV(27.7, claripy.FSORT_DOUBLE))
python3.13-angr>
python3.13-angr>         args_conc = s.batch_eval(args, 1)[0]
python3.13-angr>         assert s.eval(result, 1)[0] == 27.7
python3.13-angr>         # not almost equal!! totally equal!!! z3 is magic, if kinda slow!!!!!
python3.13-angr>         for arg_conc in args_conc:
python3.13-angr>             assert arg_conc > 1.0
python3.13-angr> >       assert sum(args_conc) == 27.7
python3.13-angr> E       assert 27.69999999999999 == 27.7
python3.13-angr> E        +  where 27.69999999999999 = sum((1.581318021319035, 1.9999200258138645, 1.0489695086229747, 1.1536260714179045, 2.2161663728262213, 5.561681990386517, ...))
python3.13-angr>
python3.13-angr> tests/factory/test_callable.py:140: AssertionError
```
