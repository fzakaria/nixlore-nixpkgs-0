From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.jupytext
Date: Thu, 18 Jun 2026 15:35:45 +0000
Message-ID: <533007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533007
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce
```shellSession
nix build github:nixos/nixpkgs/7139c17ef86025f035afea6acf2518f045d586db#python313Packages.jupytext -L
```
### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
=================================== FAILURES ===================================
___ test_move_paired_notebook_outside_of_notebook_dir_1414[async-False-True] ___
[gw2] linux -- Python 3.13.13 /nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13

tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/popen-gw2/test_move_paired_notebook_outs0')
cm = <jupytext.async_contentsmanager.build_async_jupytext_contents_manager_class.<locals>.AsyncJupytextContentsManager object at 0x7fffedd6afd0>
python_notebook = {'nbformat': 4, 'nbformat_minor': 5, 'metadata': {'kernelspec': {'display_name': 'Python 3', 'language': 'python', 'na...s///py:percent']}}, 'cells': [{'id': 'cell-1', 'cell_type': 'markdown', 'source': 'A short notebook', 'metadata': {}}]}
copy = True, config_file = False

    @pytest.mark.parametrize("copy", [False, True])
    @pytest.mark.parametrize("config_file", [False, True])
    async def test_move_paired_notebook_outside_of_notebook_dir_1414(tmp_path, cm, python_notebook, copy: bool, config_file: bool):
        cm.root_dir = str(tmp_path)
        nb = python_notebook
        if config_file:
            (tmp_path / "jupytext.toml").write_text('formats = "notebooks///ipynb,scripts///py:percent"\n')
        else:
            nb.metadata["jupytext"] = {"formats": ["notebooks///ipynb", "scripts///py:percent"]}

        # create paired notebook
        (tmp_path / "notebooks").mkdir()
        await ensure_async(cm.save(notebook_model(python_notebook), path="notebooks/my_notebook.ipynb"))
        assert (tmp_path / "notebooks" / "my_notebook.ipynb").exists()
        assert (tmp_path / "scripts" / "my_notebook.py").exists()
        folder_contents = list_folder_contents(tmp_path)
>       assert len(folder_contents) == 2 + config_file, folder_contents
E       AssertionError: ['notebooks/my_notebook.ipynb', '.jupyter_data/nbsignatures.db', '.jupyter_data/notebook_secret', 'scripts/my_notebook.py']
E       assert 4 == (2 + False)
E        +  where 4 = len(['notebooks/my_notebook.ipynb', '.jupyter_data/nbsignatures.db', '.jupyter_data/notebook_secret', 'scripts/my_notebook.py'])

tests/integration/contents_manager/test_contentsmanager.py:1811: AssertionError
___ test_move_paired_notebook_outside_of_notebook_dir_1414[async-True-False] ___
[gw2] linux -- Python 3.13.13 /nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13

tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/popen-gw2/test_move_paired_notebook_outs1')
cm = <jupytext.async_contentsmanager.build_async_jupytext_contents_manager_class.<locals>.AsyncJupytextContentsManager object at 0x7fffedd4ff70>
python_notebook = {'nbformat': 4, 'nbformat_minor': 5, 'metadata': {'kernelspec': {'display_name': 'Python 3', 'language': 'python', 'na...ersion': '3.6.4'}}, 'cells': [{'id': 'cell-1', 'cell_type': 'markdown', 'source': 'A short notebook', 'metadata': {}}]}
copy = False, config_file = True

    @pytest.mark.parametrize("copy", [False, True])
    @pytest.mark.parametrize("config_file", [False, True])
    async def test_move_paired_notebook_outside_of_notebook_dir_1414(tmp_path, cm, python_notebook, copy: bool, config_file: bool):
        cm.root_dir = str(tmp_path)
        nb = python_notebook
        if config_file:
            (tmp_path / "jupytext.toml").write_text('formats = "notebooks///ipynb,scripts///py:percent"\n')
        else:
            nb.metadata["jupytext"] = {"formats": ["notebooks///ipynb", "scripts///py:percent"]}

        # create paired notebook
        (tmp_path / "notebooks").mkdir()
        await ensure_async(cm.save(notebook_model(python_notebook), path="notebooks/my_notebook.ipynb"))
        assert (tmp_path / "notebooks" / "my_notebook.ipynb").exists()
        assert (tmp_path / "scripts" / "my_notebook.py").exists()
        folder_contents = list_folder_contents(tmp_path)
>       assert len(folder_contents) == 2 + config_file, folder_contents
E       AssertionError: ['jupytext.toml', 'notebooks/my_notebook.ipynb', '.jupyter_data/nbsignatures.db', '.jupyter_data/notebook_secret', 'scripts/my_notebook.py']
E       assert 5 == (2 + True)
E        +  where 5 = len(['jupytext.toml', 'notebooks/my_notebook.ipynb', '.jupyter_data/nbsignatures.db', '.jupyter_data/notebook_secret', 'scripts/my_notebook.py'])

tests/integration/contents_manager/test_contentsmanager.py:1811: AssertionError
___ test_move_paired_notebook_outside_of_notebook_dir_1414[async-True-True] ____
[gw2] linux -- Python 3.13.13 /nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13

tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/popen-gw2/test_move_paired_notebook_outs2')
cm = <jupytext.async_contentsmanager.build_async_jupytext_contents_manager_class.<locals>.AsyncJupytextContentsManager object at 0x7fffedcd9590>
python_notebook = {'nbformat': 4, 'nbformat_minor': 5, 'metadata': {'kernelspec': {'display_name': 'Python 3', 'language': 'python', 'na...ersion': '3.6.4'}}, 'cells': [{'id': 'cell-1', 'cell_type': 'markdown', 'source': 'A short notebook', 'metadata': {}}]}
copy = True, config_file = True

    @pytest.mark.parametrize("copy", [False, True])
    @pytest.mark.parametrize("config_file", [False, True])
    async def test_move_paired_notebook_outside_of_notebook_dir_1414(tmp_path, cm, python_notebook, copy: bool, config_file: bool):
        cm.root_dir = str(tmp_path)
        nb = python_notebook
        if config_file:
            (tmp_path / "jupytext.toml").write_text('formats = "notebooks///ipynb,scripts///py:percent"\n')
        else:
            nb.metadata["jupytext"] = {"formats": ["notebooks///ipynb", "scripts///py:percent"]}

        # create paired notebook
        (tmp_path / "notebooks").mkdir()
        await ensure_async(cm.save(notebook_model(python_notebook), path="notebooks/my_notebook.ipynb"))
        assert (tmp_path / "notebooks" / "my_notebook.ipynb").exists()
        assert (tmp_path / "scripts" / "my_notebook.py").exists()
        folder_contents = list_folder_contents(tmp_path)
>       assert len(folder_contents) == 2 + config_file, folder_contents
E       AssertionError: ['jupytext.toml', 'notebooks/my_notebook.ipynb', '.jupyter_data/nbsignatures.db', '.jupyter_data/notebook_secret', 'scripts/my_notebook.py']
E       assert 5 == (2 + True)
E        +  where 5 = len(['jupytext.toml', 'notebooks/my_notebook.ipynb', '.jupyter_data/nbsignatures.db', '.jupyter_data/notebook_secret', 'scripts/my_notebook.py'])

tests/integration/contents_manager/test_contentsmanager.py:1811: AssertionError
________ test_move_paired_notebook_outside_of_pairing_config_1414[sync] ________
[gw2] linux -- Python 3.13.13 /nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13

tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/popen-gw2/test_move_paired_notebook_outs3')
cm = <jupytext.sync_contentsmanager.build_sync_jupytext_contents_manager_class.<locals>.SyncJupytextContentsManager object at 0x7fffedcda990>
python_notebook = {'nbformat': 4, 'nbformat_minor': 5, 'metadata': {'kernelspec': {'display_name': 'Python 3', 'language': 'python', 'na...ersion': '3.6.4'}}, 'cells': [{'id': 'cell-1', 'cell_type': 'markdown', 'source': 'A short notebook', 'metadata': {}}]}

    async def test_move_paired_notebook_outside_of_pairing_config_1414(tmp_path, cm, python_notebook):
        (tmp_path / "within_config").mkdir()
        (tmp_path / "within_config" / "jupytext.toml").write_text('formats = "notebooks///ipynb,scripts///py:percent"\n')
        cm.root_dir = str(tmp_path)

        # create paired notebook
        (tmp_path / "within_config" / "notebooks").mkdir()
        await ensure_async(
            cm.save(
                notebook_model(python_notebook),
                path="within_config/notebooks/my_notebook.ipynb",
            )
        )
        assert (tmp_path / "within_config" / "notebooks" / "my_notebook.ipynb").exists()
        assert (tmp_path / "within_config" / "scripts" / "my_notebook.py").exists()
        folder_contents = list_folder_contents(tmp_path)
>       assert len(folder_contents) == 3, folder_contents
E       AssertionError: ['within_config/jupytext.toml', '.jupyter_data/nbsignatures.db', '.jupyter_data/notebook_secret', 'within_config/notebooks/my_notebook.ipynb', 'within_config/scripts/my_notebook.py']
E       assert 5 == 3
E        +  where 5 = len(['within_config/jupytext.toml', '.jupyter_data/nbsignatures.db', '.jupyter_data/notebook_secret', 'within_config/notebooks/my_notebook.ipynb', 'within_config/scripts/my_notebook.py'])

tests/integration/contents_manager/test_contentsmanager.py:1847: AssertionError
_______ test_move_paired_notebook_outside_of_pairing_config_1414[async] ________
[gw2] linux -- Python 3.13.13 /nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13

tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/popen-gw2/test_move_paired_notebook_outs4')
cm = <jupytext.async_contentsmanager.build_async_jupytext_contents_manager_class.<locals>.AsyncJupytextContentsManager object at 0x7fffedcdbed0>
python_notebook = {'nbformat': 4, 'nbformat_minor': 5, 'metadata': {'kernelspec': {'display_name': 'Python 3', 'language': 'python', 'na...ersion': '3.6.4'}}, 'cells': [{'id': 'cell-1', 'cell_type': 'markdown', 'source': 'A short notebook', 'metadata': {}}]}

    async def test_move_paired_notebook_outside_of_pairing_config_1414(tmp_path, cm, python_notebook):
        (tmp_path / "within_config").mkdir()
        (tmp_path / "within_config" / "jupytext.toml").write_text('formats = "notebooks///ipynb,scripts///py:percent"\n')
        cm.root_dir = str(tmp_path)

        # create paired notebook
        (tmp_path / "within_config" / "notebooks").mkdir()
        await ensure_async(
            cm.save(
                notebook_model(python_notebook),
                path="within_config/notebooks/my_notebook.ipynb",
            )
        )
        assert (tmp_path / "within_config" / "notebooks" / "my_notebook.ipynb").exists()
        assert (tmp_path / "within_config" / "scripts" / "my_notebook.py").exists()
        folder_contents = list_folder_contents(tmp_path)
>       assert len(folder_contents) == 3, folder_contents
E       AssertionError: ['within_config/jupytext.toml', '.jupyter_data/nbsignatures.db', '.jupyter_data/notebook_secret', 'within_config/notebooks/my_notebook.ipynb', 'within_config/scripts/my_notebook.py']
E       assert 5 == 3
E        +  where 5 = len(['within_config/jupytext.toml', '.jupyter_data/nbsignatures.db', '.jupyter_data/notebook_secret', 'within_config/notebooks/my_notebook.ipynb', 'within_config/scripts/my_notebook.py'])

tests/integration/contents_manager/test_contentsmanager.py:1847: AssertionError
___ test_move_paired_notebook_outside_of_notebook_dir_1414[sync-False-False] ___
[gw3] linux -- Python 3.13.13 /nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13

tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/popen-gw3/test_move_paired_notebook_outs0')
cm = <jupytext.sync_contentsmanager.build_sync_jupytext_contents_manager_class.<locals>.SyncJupytextContentsManager object at 0x7fffebf116d0>
python_notebook = {'nbformat': 4, 'nbformat_minor': 5, 'metadata': {'kernelspec': {'display_name': 'Python 3', 'language': 'python', 'na...s///py:percent']}}, 'cells': [{'id': 'cell-1', 'cell_type': 'markdown', 'source': 'A short notebook', 'metadata': {}}]}
copy = False, config_file = False

    @pytest.mark.parametrize("copy", [False, True])
    @pytest.mark.parametrize("config_file", [False, True])
    async def test_move_paired_notebook_outside_of_notebook_dir_1414(tmp_path, cm, python_notebook, copy: bool, config_file: bool):
        cm.root_dir = str(tmp_path)
        nb = python_notebook
        if config_file:
            (tmp_path / "jupytext.toml").write_text('formats = "notebooks///ipynb,scripts///py:percent"\n')
        else:
            nb.metadata["jupytext"] = {"formats": ["notebooks///ipynb", "scripts///py:percent"]}

        # create paired notebook
        (tmp_path / "notebooks").mkdir()
        await ensure_async(cm.save(notebook_model(python_notebook), path="notebooks/my_notebook.ipynb"))
        assert (tmp_path / "notebooks" / "my_notebook.ipynb").exists()
        assert (tmp_path / "scripts" / "my_notebook.py").exists()
        folder_contents = list_folder_contents(tmp_path)
>       assert len(folder_contents) == 2 + config_file, folder_contents
E       AssertionError: ['notebooks/my_notebook.ipynb', '.jupyter_data/nbsignatures.db', '.jupyter_data/notebook_secret', 'scripts/my_notebook.py']
E       assert 4 == (2 + False)
E        +  where 4 = len(['notebooks/my_notebook.ipynb', '.jupyter_data/nbsignatures.db', '.jupyter_data/notebook_secret', 'scripts/my_notebook.py'])

tests/integration/contents_manager/test_contentsmanager.py:1811: AssertionError
___ test_move_paired_notebook_outside_of_notebook_dir_1414[sync-False-True] ____
[gw3] linux -- Python 3.13.13 /nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13

tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/popen-gw3/test_move_paired_notebook_outs1')
cm = <jupytext.sync_contentsmanager.build_sync_jupytext_contents_manager_class.<locals>.SyncJupytextContentsManager object at 0x7fffebfc5d10>
python_notebook = {'nbformat': 4, 'nbformat_minor': 5, 'metadata': {'kernelspec': {'display_name': 'Python 3', 'language': 'python', 'na...s///py:percent']}}, 'cells': [{'id': 'cell-1', 'cell_type': 'markdown', 'source': 'A short notebook', 'metadata': {}}]}
copy = True, config_file = False

    @pytest.mark.parametrize("copy", [False, True])
    @pytest.mark.parametrize("config_file", [False, True])
    async def test_move_paired_notebook_outside_of_notebook_dir_1414(tmp_path, cm, python_notebook, copy: bool, config_file: bool):
        cm.root_dir = str(tmp_path)
        nb = python_notebook
        if config_file:
            (tmp_path / "jupytext.toml").write_text('formats = "notebooks///ipynb,scripts///py:percent"\n')
        else:
            nb.metadata["jupytext"] = {"formats": ["notebooks///ipynb", "scripts///py:percent"]}

        # create paired notebook
        (tmp_path / "notebooks").mkdir()
        await ensure_async(cm.save(notebook_model(python_notebook), path="notebooks/my_notebook.ipynb"))
        assert (tmp_path / "notebooks" / "my_notebook.ipynb").exists()
        assert (tmp_path / "scripts" / "my_notebook.py").exists()
        folder_contents = list_folder_contents(tmp_path)
>       assert len(folder_contents) == 2 + config_file, folder_contents
E       AssertionError: ['notebooks/my_notebook.ipynb', '.jupyter_data/nbsignatures.db', '.jupyter_data/notebook_secret', 'scripts/my_notebook.py']
E       assert 4 == (2 + False)
E        +  where 4 = len(['notebooks/my_notebook.ipynb', '.jupyter_data/nbsignatures.db', '.jupyter_data/notebook_secret', 'scripts/my_notebook.py'])

tests/integration/contents_manager/test_contentsmanager.py:1811: AssertionError
___ test_move_paired_notebook_outside_of_notebook_dir_1414[sync-True-False] ____
[gw3] linux -- Python 3.13.13 /nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13

tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/popen-gw3/test_move_paired_notebook_outs2')
cm = <jupytext.sync_contentsmanager.build_sync_jupytext_contents_manager_class.<locals>.SyncJupytextContentsManager object at 0x7fffebfc6e90>
python_notebook = {'nbformat': 4, 'nbformat_minor': 5, 'metadata': {'kernelspec': {'display_name': 'Python 3', 'language': 'python', 'na...ersion': '3.6.4'}}, 'cells': [{'id': 'cell-1', 'cell_type': 'markdown', 'source': 'A short notebook', 'metadata': {}}]}
copy = False, config_file = True

    @pytest.mark.parametrize("copy", [False, True])
    @pytest.mark.parametrize("config_file", [False, True])
    async def test_move_paired_notebook_outside_of_notebook_dir_1414(tmp_path, cm, python_notebook, copy: bool, config_file: bool):
        cm.root_dir = str(tmp_path)
        nb = python_notebook
        if config_file:
            (tmp_path / "jupytext.toml").write_text('formats = "notebooks///ipynb,scripts///py:percent"\n')
        else:
            nb.metadata["jupytext"] = {"formats": ["notebooks///ipynb", "scripts///py:percent"]}

        # create paired notebook
        (tmp_path / "notebooks").mkdir()
        await ensure_async(cm.save(notebook_model(python_notebook), path="notebooks/my_notebook.ipynb"))
        assert (tmp_path / "notebooks" / "my_notebook.ipynb").exists()
        assert (tmp_path / "scripts" / "my_notebook.py").exists()
        folder_contents = list_folder_contents(tmp_path)
>       assert len(folder_contents) == 2 + config_file, folder_contents
E       AssertionError: ['jupytext.toml', 'notebooks/my_notebook.ipynb', '.jupyter_data/nbsignatures.db', '.jupyter_data/notebook_secret', 'scripts/my_notebook.py']
E       assert 5 == (2 + True)
E        +  where 5 = len(['jupytext.toml', 'notebooks/my_notebook.ipynb', '.jupyter_data/nbsignatures.db', '.jupyter_data/notebook_secret', 'scripts/my_notebook.py'])

tests/integration/contents_manager/test_contentsmanager.py:1811: AssertionError
____ test_move_paired_notebook_outside_of_notebook_dir_1414[sync-True-True] ____
[gw3] linux -- Python 3.13.13 /nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13

tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/popen-gw3/test_move_paired_notebook_outs3')
cm = <jupytext.sync_contentsmanager.build_sync_jupytext_contents_manager_class.<locals>.SyncJupytextContentsManager object at 0x7fffebfc7cf0>
python_notebook = {'nbformat': 4, 'nbformat_minor': 5, 'metadata': {'kernelspec': {'display_name': 'Python 3', 'language': 'python', 'na...ersion': '3.6.4'}}, 'cells': [{'id': 'cell-1', 'cell_type': 'markdown', 'source': 'A short notebook', 'metadata': {}}]}
copy = True, config_file = True

    @pytest.mark.parametrize("copy", [False, True])
    @pytest.mark.parametrize("config_file", [False, True])
    async def test_move_paired_notebook_outside_of_notebook_dir_1414(tmp_path, cm, python_notebook, copy: bool, config_file: bool):
        cm.root_dir = str(tmp_path)
        nb = python_notebook
        if config_file:
            (tmp_path / "jupytext.toml").write_text('formats = "notebooks///ipynb,scripts///py:percent"\n')
        else:
            nb.metadata["jupytext"] = {"formats": ["notebooks///ipynb", "scripts///py:percent"]}

        # create paired notebook
        (tmp_path / "notebooks").mkdir()
        await ensure_async(cm.save(notebook_model(python_notebook), path="notebooks/my_notebook.ipynb"))
        assert (tmp_path / "notebooks" / "my_notebook.ipynb").exists()
        assert (tmp_path / "scripts" / "my_notebook.py").exists()
        folder_contents = list_folder_contents(tmp_path)
>       assert len(folder_contents) == 2 + config_file, folder_contents
E       AssertionError: ['jupytext.toml', 'notebooks/my_notebook.ipynb', '.jupyter_data/nbsignatures.db', '.jupyter_data/notebook_secret', 'scripts/my_notebook.py']
E       assert 5 == (2 + True)
E        +  where 5 = len(['jupytext.toml', 'notebooks/my_notebook.ipynb', '.jupyter_data/nbsignatures.db', '.jupyter_data/notebook_secret', 'scripts/my_notebook.py'])

tests/integration/contents_manager/test_contentsmanager.py:1811: AssertionError
__ test_move_paired_notebook_outside_of_notebook_dir_1414[async-False-False] ___
[gw3] linux -- Python 3.13.13 /nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13

tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/popen-gw3/test_move_paired_notebook_outs4')
cm = <jupytext.async_contentsmanager.build_async_jupytext_contents_manager_class.<locals>.AsyncJupytextContentsManager object at 0x7fffebf594f0>
python_notebook = {'nbformat': 4, 'nbformat_minor': 5, 'metadata': {'kernelspec': {'display_name': 'Python 3', 'language': 'python', 'na...s///py:percent']}}, 'cells': [{'id': 'cell-1', 'cell_type': 'markdown', 'source': 'A short notebook', 'metadata': {}}]}
copy = False, config_file = False

    @pytest.mark.parametrize("copy", [False, True])
    @pytest.mark.parametrize("config_file", [False, True])
    async def test_move_paired_notebook_outside_of_notebook_dir_1414(tmp_path, cm, python_notebook, copy: bool, config_file: bool):
        cm.root_dir = str(tmp_path)
        nb = python_notebook
        if config_file:
            (tmp_path / "jupytext.toml").write_text('formats = "notebooks///ipynb,scripts///py:percent"\n')
        else:
            nb.metadata["jupytext"] = {"formats": ["notebooks///ipynb", "scripts///py:percent"]}

        # create paired notebook
        (tmp_path / "notebooks").mkdir()
        await ensure_async(cm.save(notebook_model(python_notebook), path="notebooks/my_notebook.ipynb"))
        assert (tmp_path / "notebooks" / "my_notebook.ipynb").exists()
        assert (tmp_path / "scripts" / "my_notebook.py").exists()
        folder_contents = list_folder_contents(tmp_path)
>       assert len(folder_contents) == 2 + config_file, folder_contents
E       AssertionError: ['notebooks/my_notebook.ipynb', '.jupyter_data/nbsignatures.db', '.jupyter_data/notebook_secret', 'scripts/my_notebook.py']
E       assert 4 == (2 + False)
E        +  where 4 = len(['notebooks/my_notebook.ipynb', '.jupyter_data/nbsignatures.db', '.jupyter_data/notebook_secret', 'scripts/my_notebook.py'])

tests/integration/contents_manager/test_contentsmanager.py:1811: AssertionError
=========================== short test summary info ============================
FAILED tests/integration/contents_manager/test_contentsmanager.py::test_move_paired_notebook_outside_of_notebook_dir_1414[async-False-True] - AssertionError: ['notebooks/my_notebook.ipynb', '.jupyter_data/nbsignatures...
FAILED tests/integration/contents_manager/test_contentsmanager.py::test_move_paired_notebook_outside_of_notebook_dir_1414[async-True-False] - AssertionError: ['jupytext.toml', 'notebooks/my_notebook.ipynb', '.jupyter_...
FAILED tests/integration/contents_manager/test_contentsmanager.py::test_move_paired_notebook_outside_of_notebook_dir_1414[async-True-True] - AssertionError: ['jupytext.toml', 'notebooks/my_notebook.ipynb', '.jupyter_...
FAILED tests/integration/contents_manager/test_contentsmanager.py::test_move_paired_notebook_outside_of_pairing_config_1414[sync] - AssertionError: ['within_config/jupytext.toml', '.jupyter_data/nbsignatures...
FAILED tests/integration/contents_manager/test_contentsmanager.py::test_move_paired_notebook_outside_of_pairing_config_1414[async] - AssertionError: ['within_config/jupytext.toml', '.jupyter_data/nbsignatures...
FAILED tests/integration/contents_manager/test_contentsmanager.py::test_move_paired_notebook_outside_of_notebook_dir_1414[sync-False-False] - AssertionError: ['notebooks/my_notebook.ipynb', '.jupyter_data/nbsignatures...
FAILED tests/integration/contents_manager/test_contentsmanager.py::test_move_paired_notebook_outside_of_notebook_dir_1414[sync-False-True] - AssertionError: ['notebooks/my_notebook.ipynb', '.jupyter_data/nbsignatures...
FAILED tests/integration/contents_manager/test_contentsmanager.py::test_move_paired_notebook_outside_of_notebook_dir_1414[sync-True-False] - AssertionError: ['jupytext.toml', 'notebooks/my_notebook.ipynb', '.jupyter_...
FAILED tests/integration/contents_manager/test_contentsmanager.py::test_move_paired_notebook_outside_of_notebook_dir_1414[sync-True-True] - AssertionError: ['jupytext.toml', 'notebooks/my_notebook.ipynb', '.jupyter_...
FAILED tests/integration/contents_manager/test_contentsmanager.py::test_move_paired_notebook_outside_of_notebook_dir_1414[async-False-False] - AssertionError: ['notebooks/my_notebook.ipynb', '.jupyter_data/nbsignatures...
=========== 10 failed, 3866 passed, 170 skipped in 86.03s (0:01:26) ============
```
### Additional context

The failing tests seem to be flaky and when I disable them others start to fail as well. Hydra doesn't seem to be encountering this issue:
```shellSession
$ hydra-check python313Packages.jupytext
Build Status for nixpkgs.python313Packages.jupytext.x86_64-linux on jobset nixos/unstable
https://hydra.nixos.org/job/nixos/unstable/nixpkgs.python313Packages.jupytext.x86_64-linux
✔              python3.13-jupytext-1.18.1  2026-06-11  https://hydra.nixos.org/build/331483989
✔              python3.13-jupytext-1.18.1  2026-05-22  https://hydra.nixos.org/build/329637654
⏹ (Cancelled)  python3.13-jupytext-1.18.1  2026-05-16  https://hydra.nixos.org/build/329069808
✔              python3.13-jupytext-1.18.1  2026-05-12  https://hydra.nixos.org/build/328680223
✔              python3.13-jupytext-1.18.1  2026-05-01  https://hydra.nixos.org/build/327813368
✔              python3.13-jupytext-1.18.1  2026-04-28  https://hydra.nixos.org/build/327598978
✔              python3.13-jupytext-1.18.1  2026-04-24  https://hydra.nixos.org/build/326864717
✔              python3.13-jupytext-1.18.1  2026-03-29  https://hydra.nixos.org/build/325238374
✔              python3.13-jupytext-1.18.1  2026-03-21  https://hydra.nixos.org/build/324290720
✔              python3.13-jupytext-1.18.1  2026-03-03  https://hydra.nixos.org/build/323095856
```
Although the package has been queued since the [last evaluation](https://hydra.nixos.org/eval/1826366?filter=jupytext&compare=1826357&full=#tabs-unfinished), so that could change.

PS: the issue has been encountered while [packaging `datalib`](https://github.com/NixOS/nixpkgs/pull/532949), which has a dependency (`jupyterlite-sphinx`) that requires `jupytext`, which I've opted to override and disable its tests for now until this is fixed.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.12-xanmod1, NixOS, 26.05 (Yarara), 26.05.20260608.bd0ff2d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `""`
 - nixpkgs: `/nix/store/vlq3lnsh2xij0d9blab16pq0sr09z4nl-source`

### Notify maintainers

@GaetanLepage @natsukium @thomasjm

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
GitHub: https://github.com/NixOS/nixpkgs/issues/533007
