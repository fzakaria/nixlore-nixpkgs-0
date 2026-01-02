From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.deal
Date: Fri, 02 Jan 2026 15:10:47 +0000
Message-ID: <476255.c3705554732@nixpkgs.nixlore.dev>
In-Reply-To: <476255@nixpkgs.nixlore.dev>
References: <476255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476255#issuecomment-3705554732
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logs from the failing test are as follows:
```
python3.13-deal> ____________________________ test_marhsmallow_stubs ____________________________
python3.13-deal>     @pytest.mark.skipif(astroid is None, reason='astroid is not installed')
python3.13-deal>     def test_marhsmallow_stubs():
python3.13-deal>         stubs = StubsManager()
python3.13-deal>
python3.13-deal>         text = """
python3.13-deal>             from marshmallow.utils import from_iso_datetime
python3.13-deal>
python3.13-deal>             @deal.raises()
python3.13-deal>             def child():
python3.13-deal>                 return from_iso_datetime('example')
python3.13-deal>         """
python3.13-deal>         tree = astroid.parse(dedent(text))
python3.13-deal>         print(tree.repr_tree())
python3.13-deal>         func_tree = tree.body[-1].body
python3.13-deal>         returns = tuple(r.value for r in get_exceptions(body=func_tree, stubs=stubs))
python3.13-deal> >       assert returns == (ValueError,)
python3.13-deal> E       AssertionError: assert () == (<class 'ValueError'>,)
python3.13-deal> E
python3.13-deal> E         Right contains one more item: <class 'ValueError'>
python3.13-deal> E
python3.13-deal> E         Full diff:
python3.13-deal> E         + ()
python3.13-deal> E         - (
python3.13-deal> E         -     <class 'ValueError'>,
python3.13-deal> E         - )
python3.13-deal> tests/test_linter/test_extractors/test_exceptions_stubs.py:144: AssertionError
python3.13-deal> ----------------------------- Captured stdout call -----------------------------
python3.13-deal> Module(
python3.13-deal>    name='',
python3.13-deal>    file='<?>',
python3.13-deal>    path=['<?>'],
python3.13-deal>    package=False,
python3.13-deal>    pure_python=True,
python3.13-deal>    future_imports=set(),
python3.13-deal>    doc_node=None,
python3.13-deal>    body=[ImportFrom(
python3.13-deal>          modname='marshmallow.utils',
python3.13-deal>          names=[['from_iso_datetime', None]],
python3.13-deal>          level=None),
python3.13-deal>       FunctionDef(
python3.13-deal>          name='child',
python3.13-deal>          position=[
python3.13-deal>             5,
python3.13-deal>             0,
python3.13-deal>             5,
python3.13-deal>             9],
python3.13-deal>          decorators=Decorators(nodes=[Call(
python3.13-deal>                   func=Attribute(
python3.13-deal>                      attrname='raises',
python3.13-deal>                      expr=Name(name='deal')),
python3.13-deal>                   args=[],
python3.13-deal>                   keywords=[])]),
python3.13-deal>          args=Arguments(
python3.13-deal>             vararg=None,
python3.13-deal>             kwarg=None,
python3.13-deal>             args=[],
python3.13-deal>             defaults=[],
python3.13-deal>             kwonlyargs=[],
python3.13-deal>             posonlyargs=[],
python3.13-deal>             posonlyargs_annotations=[],
python3.13-deal>             kw_defaults=[],
python3.13-deal>             annotations=[],
python3.13-deal>             varargannotation=None,
python3.13-deal>             kwargannotation=None,
python3.13-deal>             kwonlyargs_annotations=[],
python3.13-deal>             type_comment_args=[],
python3.13-deal>             type_comment_kwonlyargs=[],
python3.13-deal>             type_comment_posonlyargs=[]),
python3.13-deal>          returns=None,
python3.13-deal>          type_params=[],
python3.13-deal>          doc_node=None,
python3.13-deal>          body=[Return(value=Call(
python3.13-deal>                   func=Name(name='from_iso_datetime'),
python3.13-deal>                   args=[Const(
python3.13-deal>                         value='example',
python3.13-deal>                         kind=None)],
python3.13-deal>                   keywords=[]))])])
```
