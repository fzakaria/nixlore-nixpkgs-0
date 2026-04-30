From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] frama-c: 31.0 -> 32.1
Date: Thu, 30 Apr 2026 09:01:43 +0000
Message-ID: <512924.c4351109819@nixpkgs.nixlore.dev>
In-Reply-To: <512924@nixpkgs.nixlore.dev>
References: <512924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512924#issuecomment-4351109819
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `ocamlPackages.frama-c-luncov`:

~~~
File "commons.ml", line 33, characters 11-15:
33 |   | Const (CStr str) -> Some str
                ^^^^
Error: This variant pattern is expected to have type
         Frama_c_kernel.Cil_types.constant
       There is no constructor CStr within type Frama_c_kernel.Cil_types.constant
~~~

~~~
File "instrument.ml", line 203, characters 20-63:
203 |       | Call (None, {enode=(Lval (Var {vname=name}, NoOffset))}, idexp::cond::tagexp::_, loc)
                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Error: This pattern should not be a record, the expected type is
       Frama_c_kernel.Cil_types.lhost
~~~

~~~
File "instrument_multicore.ml", line 89, characters 20-63:
89 |       | Call (None, {enode=(Lval (Var {vname=name}, NoOffset))}, idexp::cond::tagexp::_, loc)
                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Error: This pattern should not be a record, the expected type is
       Frama_c_kernel.Cil_types.lhost
~~~
