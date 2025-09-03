From: "MelihDarcanxyz" <MelihDarcanxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.12-torch-geometric
Date: Wed, 03 Sep 2025 21:59:51 +0000
Message-ID: <439992.c3250949178@nixpkgs.nixlore.dev>
In-Reply-To: <439992@nixpkgs.nixlore.dev>
References: <439992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439992#issuecomment-3250949178
X-GitHub-Login: MelihDarcanxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
    
        def collect_tensor_attrs(m: torch.nn.Module,
>                                prefix_atoms: st.List[str]):
[1m[31mE                                AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'[0m

[1m[31mtorch_geometric/nn/fx.py[0m:314: AttributeError
[31m[1m_______________________ test_to_hetero_with_basic_model ________________________[0m

    def test_to_hetero_with_basic_model():
        x_dict = {
            'paper': torch.randn(100, 16),
            'author': torch.randn(100, 16),
        }
        edge_index_dict = {
            ('paper', 'cites', 'paper'):
            torch.randint(100, (2, 200), dtype=torch.long),
            ('paper', 'written_by', 'author'):
            torch.randint(100, (2, 200), dtype=torch.long),
            ('author', 'writes', 'paper'):
            torch.randint(100, (2, 200), dtype=torch.long),
        }
    
        metadata = list(x_dict.keys()), list(edge_index_dict.keys())
    
        model = GraphSAGE((-1, -1), 32, num_layers=3)
>       model = to_hetero(model, metadata, debug=False)

[1m[31mtest/nn/test_to_hetero_transformer.py[0m:357: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31mtorch_geometric/nn/to_hetero_transformer.py[0m:119: in to_hetero
    transformer = ToHeteroTransformer(module, metadata, aggr, input_map, debug)
[1m[31mtorch_geometric/nn/to_hetero_transformer.py[0m:143: in __init__
    super().__init__(module, input_map, debug)
[1m[31mtorch_geometric/nn/fx.py[0m:74: in __init__
    self.gm = symbolic_trace(module)
[1m[31mtorch_geometric/nn/fx.py[0m:375: in symbolic_trace
    return GraphModule(module, Tracer().trace(module, concrete_args))
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <torch_geometric.nn.fx.symbolic_trace.<locals>.Tracer object at 0x7ffcc9510e00>
root = GraphSAGE((-1, -1), 32, num_layers=3), concrete_args = None

    @st.compatibility(is_backward_compatible=True)
    def trace(self, root: st.Union[torch.nn.Module, st.Callable[..., Any]],
              concrete_args: Optional[Dict[str, Any]] = None) -> Graph:
    
        if isinstance(root, torch.nn.Module):
            self.root = root
            fn = type(root).forward
            self.submodule_paths = {
                mod: name
                for name, mod in root.named_modules()
            }
        else:
            self.root = torch.nn.Module()
            fn = root
    
        tracer_cls: Optional[st.Type['Tracer']] = getattr(
            self, '__class__', None)
        self.graph = Graph(tracer_cls=tracer_cls)
    
        self.tensor_attrs: Dict[st.Union[torch.Tensor, st.ScriptObject],
                                str] = {}
    
        def collect_tensor_attrs(m: torch.nn.Module,
>                                prefix_atoms: st.List[str]):
[1m[31mE                                AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'[0m

[1m[31mtorch_geometric/nn/fx.py[0m:314: AttributeError
[31m[1m_____________________ test_to_hetero_and_rgcn_equal_output _____________________[0m

    def test_to_hetero_and_rgcn_equal_output():
        torch.manual_seed(1234)
    
        # Run `RGCN`:
        x = torch.randn(10, 16)  # 6 paper nodes, 4 author nodes
        adj = (torch.rand(10, 10) > 0.5)
        adj[6:, 6:] = False
        edge_index = adj.nonzero(as_tuple=False).t().contiguous()
        row, col = edge_index
    
        # # 0 = paper<->paper, 1 = paper->author, 2 = author->paper
        edge_type = torch.full((edge_index.size(1), ), -1, dtype=torch.long)
        edge_type[(row < 6) & (col < 6)] = 0
        edge_type[(row < 6) & (col >= 6)] = 1
        edge_type[(row >= 6) & (col < 6)] = 2
        assert edge_type.min() == 0
    
        conv = RGCNConv(16, 32, num_relations=3, aggr='sum')
        out1 = conv(x, edge_index, edge_type)
    
        # Run `to_hetero`:
        x_dict = {
            'paper': x[:6],
            'author': x[6:],
        }
        edge_index_dict = {
            ('paper', '_', 'paper'):
            edge_index[:, edge_type == 0],
            ('paper', '_', 'author'):
            edge_index[:, edge_type == 1] - torch.tensor([[0], [6]]),
            ('author', '_', 'paper'):
            edge_index[:, edge_type == 2] - torch.tensor([[6], [0]]),
        }
    
        if torch_geometric.typing.WITH_TORCH_SPARSE:
            adj_t_dict = {
                key: SparseTensor.from_edge_index(edge_index).t()
                for key, edge_index in edge_index_dict.items()
            }
    
        node_types, edge_types = list(x_dict.keys()), list(edge_index_dict.keys())
    
>       model = to_hetero(RGCN(16, 32), (node_types, edge_types))

[1m[31mtest/nn/test_to_hetero_transformer.py[0m:433: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31mtorch_geometric/nn/to_hetero_transformer.py[0m:119: in to_hetero
    transformer = ToHeteroTransformer(module, metadata, aggr, input_map, debug)
[1m[31mtorch_geometric/nn/to_hetero_transformer.py[0m:143: in __init__
    super().__init__(module, input_map, debug)
[1m[31mtorch_geometric/nn/fx.py[0m:74: in __init__
    self.gm = symbolic_trace(module)
[1m[31mtorch_geometric/nn/fx.py[0m:375: in symbolic_trace
    return GraphModule(module, Tracer().trace(module, concrete_args))
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <torch_geometric.nn.fx.symbolic_trace.<locals>.Tracer object at 0x7ffcc94d43e0>
root = RGCN(
  (conv): GraphConv()
  (lin): Linear(in_features=16, out_features=32, bias=True)
)
concrete_args = None

    @st.compatibility(is_backward_compatible=True)
    def trace(self, root: st.Union[torch.nn.Module, st.Callable[..., Any]],
              concrete_args: Optional[Dict[str, Any]] = None) -> Graph:
    
        if isinstance(root, torch.nn.Module):
            self.root = root
            fn = type(root).forward
            self.submodule_paths = {
                mod: name
                for name, mod in root.named_modules()
            }
        else:
            self.root = torch.nn.Module()
            fn = root
    
        tracer_cls: Optional[st.Type['Tracer']] = getattr(
            self, '__class__', None)
        self.graph = Graph(tracer_cls=tracer_cls)
    
        self.tensor_attrs: Dict[st.Union[torch.Tensor, st.ScriptObject],
                                str] = {}
    
        def collect_tensor_attrs(m: torch.nn.Module,
>                                prefix_atoms: st.List[str]):
[1m[31mE                                AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'[0m

[1m[31mtorch_geometric/nn/fx.py[0m:314: AttributeError
[31m[1m__________________________ test_graph_level_to_hetero __________________________[0m

    def test_graph_level_to_hetero():
        x_dict = {
            'paper': torch.randn(100, 16),
            'author': torch.randn(100, 16),
        }
        edge_index_dict = {
            ('paper', 'written_by', 'author'):
            torch.randint(100, (2, 200), dtype=torch.long),
            ('author', 'writes', 'paper'):
            torch.randint(100, (2, 200), dtype=torch.long),
        }
        batch_dict = {
            'paper': torch.zeros(100, dtype=torch.long),
            'author': torch.zeros(100, dtype=torch.long),
        }
    
        metadata = list(x_dict.keys()), list(edge_index_dict.keys())
    
        model = GraphLevelGNN()
>       model = to_hetero(model, metadata, aggr='mean', debug=False)

[1m[31mtest/nn/test_to_hetero_transformer.py[0m:486: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31mtorch_geometric/nn/to_hetero_transformer.py[0m:119: in to_hetero
    transformer = ToHeteroTransformer(module, metadata, aggr, input_map, debug)
[1m[31mtorch_geometric/nn/to_hetero_transformer.py[0m:143: in __init__
    super().__init__(module, input_map, debug)
[1m[31mtorch_geometric/nn/fx.py[0m:74: in __init__
    self.gm = symbolic_trace(module)
[1m[31mtorch_geometric/nn/fx.py[0m:375: in symbolic_trace
    return GraphModule(module, Tracer().trace(module, concrete_args))
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <torch_geometric.nn.fx.symbolic_trace.<locals>.Tracer object at 0x7ffcc9512e10>
root = GraphLevelGNN(
  (conv): SAGEConv(16, 32, aggr=mean)
  (pool): MeanAggregation()
  (lin): Linear(in_features=32, out_features=64, bias=True)
)
concrete_args = None

    @st.compatibility(is_backward_compatible=True)
    def trace(self, root: st.Union[torch.nn.Module, st.Callable[..., Any]],
              concrete_args: Optional[Dict[str, Any]] = None) -> Graph:
    
        if isinstance(root, torch.nn.Module):
            self.root = root
            fn = type(root).forward
            self.submodule_paths = {
                mod: name
                for name, mod in root.named_modules()
            }
        else:
            self.root = torch.nn.Module()
            fn = root
    
        tracer_cls: Optional[st.Type['Tracer']] = getattr(
            self, '__class__', None)
        self.graph = Graph(tracer_cls=tracer_cls)
    
        self.tensor_attrs: Dict[st.Union[torch.Tensor, st.ScriptObject],
                                str] = {}
    
        def collect_tensor_attrs(m: torch.nn.Module,
>                                prefix_atoms: st.List[str]):
[1m[31mE                                AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'[0m

[1m[31mtorch_geometric/nn/fx.py[0m:314: AttributeError
[31m[1m___________________ test_hetero_transformer_self_loop_error ____________________[0m

    def test_hetero_transformer_self_loop_error():
>       to_hetero(ModelLoops(), metadata=(['a'], [('a', 'to', 'a')]))

[1m[31mtest/nn/test_to_hetero_transformer.py[0m:510: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31mtorch_geometric/nn/to_hetero_transformer.py[0m:119: in to_hetero
    transformer = ToHeteroTransformer(module, metadata, aggr, input_map, debug)
[1m[31mtorch_geometric/nn/to_hetero_transformer.py[0m:143: in __init__
    super().__init__(module, input_map, debug)
[1m[31mtorch_geometric/nn/fx.py[0m:74: in __init__
    self.gm = symbolic_trace(module)
[1m[31mtorch_geometric/nn/fx.py[0m:375: in symbolic_trace
    return GraphModule(module, Tracer().trace(module, concrete_args))
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <torch_geometric.nn.fx.symbolic_trace.<locals>.Tracer object at 0x7ffcd0fbe660>
root = ModelLoops(
  (conv): MessagePassingLoops()
), concrete_args = None

    @st.compatibility(is_backward_compatible=True)
    def trace(self, root: st.Union[torch.nn.Module, st.Callable[..., Any]],
              concrete_args: Optional[Dict[str, Any]] = None) -> Graph:
    
        if isinstance(root, torch.nn.Module):
            self.root = root
            fn = type(root).forward
            self.submodule_paths = {
                mod: name
                for name, mod in root.named_modules()
            }
        else:
            self.root = torch.nn.Module()
            fn = root
    
        tracer_cls: Optional[st.Type['Tracer']] = getattr(
            self, '__class__', None)
        self.graph = Graph(tracer_cls=tracer_cls)
    
        self.tensor_attrs: Dict[st.Union[torch.Tensor, st.ScriptObject],
                                str] = {}
    
        def collect_tensor_attrs(m: torch.nn.Module,
>                                prefix_atoms: st.List[str]):
[1m[31mE                                AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'[0m

[1m[31mtorch_geometric/nn/fx.py[0m:314: AttributeError
[31m[1m___________________________ test_to_hetero_validate ____________________________[0m

    def test_to_hetero_validate():
        model = Net1()
        metadata = (['my test'], [('my test', 'rel', 'my test')])
    
        with pytest.warns(UserWarning, match="letters, numbers and underscores"):
>           model = to_hetero(model, metadata, debug=False)

[1m[31mtest/nn/test_to_hetero_transformer.py[0m:521: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31mtorch_geometric/nn/to_hetero_transformer.py[0m:119: in to_hetero
    transformer = ToHeteroTransformer(module, metadata, aggr, input_map, debug)
[1m[31mtorch_geometric/nn/to_hetero_transformer.py[0m:143: in __init__
    super().__init__(module, input_map, debug)
[1m[31mtorch_geometric/nn/fx.py[0m:74: in __init__
    self.gm = symbolic_trace(module)
[1m[31mtorch_geometric/nn/fx.py[0m:375: in symbolic_trace
    return GraphModule(module, Tracer().trace(module, concrete_args))
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <torch_geometric.nn.fx.symbolic_trace.<locals>.Tracer object at 0x7ffcc94f34d0>
root = Net1(
  (lin1): Linear(in_features=16, out_features=32, bias=True)
  (lin2): Linear(in_features=8, out_features=16, bias=True)
)
concrete_args = None

    @st.compatibility(is_backward_compatible=True)
    def trace(self, root: st.Union[torch.nn.Module, st.Callable[..., Any]],
              concrete_args: Optional[Dict[str, Any]] = None) -> Graph:
    
        if isinstance(root, torch.nn.Module):
            self.root = root
            fn = type(root).forward
            self.submodule_paths = {
                mod: name
                for name, mod in root.named_modules()
            }
        else:
            self.root = torch.nn.Module()
            fn = root
    
        tracer_cls: Optional[st.Type['Tracer']] = getattr(
            self, '__class__', None)
        self.graph = Graph(tracer_cls=tracer_cls)
    
        self.tensor_attrs: Dict[st.Union[torch.Tensor, st.ScriptObject],
                                str] = {}
    
        def collect_tensor_attrs(m: torch.nn.Module,
>                                prefix_atoms: st.List[str]):
[1m[31mE                                AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'[0m

[1m[31mtorch_geometric/nn/fx.py[0m:314: AttributeError

[33mDuring handling of the above exception, another exception occurred:[0m

    def test_to_hetero_validate():
        model = Net1()
        metadata = (['my test'], [('my test', 'rel', 'my test')])
    
>       with pytest.warns(UserWarning, match="letters, numbers and underscores"):
[1m[31mE       Failed: DID NOT WARN. No warnings of type (<class 'UserWarning'>,) were emitted.[0m
[1m[31mE        Emitted warnings: [].[0m

[1m[31mtest/nn/test_to_hetero_transformer.py[0m:520: Failed
[31m[1m_______________________ test_to_hetero_on_static_graphs ________________________[0m

    def test_to_hetero_on_static_graphs():
        x_dict = {
            'paper': torch.randn(4, 100, 16),
            'author': torch.randn(4, 100, 16),
        }
        edge_index_dict = {
            ('paper', 'written_by', 'author'): torch.randint(100, (2, 200)),
            ('author', 'writes', 'paper'): torch.randint(100, (2, 200)),
        }
    
        metadata = list(x_dict.keys()), list(edge_index_dict.keys())
>       model = to_hetero(Net4(), metadata, debug=False)

[1m[31mtest/nn/test_to_hetero_transformer.py[0m:535: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31mtorch_geometric/nn/to_hetero_transformer.py[0m:119: in to_hetero
    transformer = ToHeteroTransformer(module, metadata, aggr, input_map, debug)
[1m[31mtorch_geometric/nn/to_hetero_transformer.py[0m:143: in __init__
    super().__init__(module, input_map, debug)
[1m[31mtorch_geometric/nn/fx.py[0m:74: in __init__
    self.gm = symbolic_trace(module)
[1m[31mtorch_geometric/nn/fx.py[0m:375: in symbolic_trace
    return GraphModule(module, Tracer().trace(module, concrete_args))
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <torch_geometric.nn.fx.symbolic_trace.<locals>.Tracer object at 0x7ffcede0eed0>
root = Net4(
  (conv1): SAGEConv(16, 16, aggr=mean)
  (conv2): SAGEConv(16, 16, aggr=mean)
  (lin1): Linear(in_features=48, out_features=32, bias=True)
)
concrete_args = None

    @st.compatibility(is_backward_compatible=True)
    def trace(self, root: st.Union[torch.nn.Module, st.Callable[..., Any]],
              concrete_args: Optional[Dict[str, Any]] = None) -> Graph:
    
        if isinstance(root, torch.nn.Module):
            self.root = root
            fn = type(root).forward
            self.submodule_paths = {
                mod: name
                for name, mod in root.named_modules()
            }
        else:
            self.root = torch.nn.Module()
            fn = root
    
        tracer_cls: Optional[st.Type['Tracer']] = getattr(
            self, '__class__', None)
        self.graph = Graph(tracer_cls=tracer_cls)
    
        self.tensor_attrs: Dict[st.Union[torch.Tensor, st.ScriptObject],
                                str] = {}
    
        def collect_tensor_attrs(m: torch.nn.Module,
>                                prefix_atoms: st.List[str]):
[1m[31mE                                AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'[0m

[1m[31mtorch_geometric/nn/fx.py[0m:314: AttributeError
[31m[1m__________________________ test_to_hetero_with_bases ___________________________[0m

    def test_to_hetero_with_bases():
        metadata = (['paper', 'author'], [('paper', 'cites', 'paper'),
                                          ('paper', 'written_by', 'author'),
                                          ('author', 'writes', 'paper')])
    
        x_dict = {'paper': torch.randn(100, 16), 'author': torch.randn(100, 8)}
        edge_index_dict = {
            ('paper', 'cites', 'paper'):
            torch.randint(100, (2, 200), dtype=torch.long),
            ('paper', 'written_by', 'author'):
            torch.randint(100, (2, 200), dtype=torch.long),
            ('author', 'writes', 'paper'):
            torch.randint(100, (2, 200), dtype=torch.long),
        }
        edge_attr_dict = {
            ('paper', 'cites', 'paper'): torch.randn(200, 8),
            ('paper', 'written_by', 'author'): torch.randn(200, 8),
            ('author', 'writes', 'paper'): torch.randn(200, 8),
        }
    
        model = Net1()
        in_channels = {'x': 16, 'edge_attr': 8}
>       model = to_hetero_with_bases(model, metadata, num_bases=4,
                                     in_channels=in_channels, debug=False)

[1m[31mtest/nn/test_to_hetero_with_bases_transformer.py[0m:135: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31mtorch_geometric/nn/to_hetero_with_bases_transformer.py[0m:132: in to_hetero_with_bases
    transformer = ToHeteroWithBasesTransformer(module, metadata, num_bases,
[1m[31mtorch_geometric/nn/to_hetero_with_bases_transformer.py[0m:147: in __init__
    super().__init__(module, input_map, debug)
[1m[31mtorch_geometric/nn/fx.py[0m:74: in __init__
    self.gm = symbolic_trace(module)
[1m[31mtorch_geometric/nn/fx.py[0m:375: in symbolic_trace
    return GraphModule(module, Tracer().trace(module, concrete_args))
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <torch_geometric.nn.fx.symbolic_trace.<locals>.Tracer object at 0x7ffcc94c1160>
root = Net1(
  (lin1): Linear(in_features=16, out_features=32, bias=True)
  (lin2): Linear(in_features=8, out_features=16, bias=True)
)
concrete_args = None

    @st.compatibility(is_backward_compatible=True)
    def trace(self, root: st.Union[torch.nn.Module, st.Callable[..., Any]],
              concrete_args: Optional[Dict[str, Any]] = None) -> Graph:
    
        if isinstance(root, torch.nn.Module):
            self.root = root
            fn = type(root).forward
            self.submodule_paths = {
                mod: name
                for name, mod in root.named_modules()
            }
        else:
            self.root = torch.nn.Module()
            fn = root
    
        tracer_cls: Optional[st.Type['Tracer']] = getattr(
            self, '__class__', None)
        self.graph = Graph(tracer_cls=tracer_cls)
    
        self.tensor_attrs: Dict[st.Union[torch.Tensor, st.ScriptObject],
                                str] = {}
    
        def collect_tensor_attrs(m: torch.nn.Module,
>                                prefix_atoms: st.List[str]):
[1m[31mE                                AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'[0m

[1m[31mtorch_geometric/nn/fx.py[0m:314: AttributeError
[31m[1m_______________ test_to_hetero_with_bases_and_rgcn_equal_output ________________[0m

    def test_to_hetero_with_bases_and_rgcn_equal_output():
        torch.manual_seed(1234)
    
        # Run `RGCN` with basis decomposition:
        x = torch.randn(10, 16)  # 6 paper nodes, 4 author nodes
        adj = (torch.rand(10, 10) > 0.5)
        adj[6:, 6:] = False
        edge_index = adj.nonzero(as_tuple=False).t().contiguous()
        row, col = edge_index
    
        # # 0 = paper<->paper, 1 = author->paper, 2 = paper->author
        edge_type = torch.full((edge_index.size(1), ), -1, dtype=torch.long)
        edge_type[(row < 6) & (col < 6)] = 0
        edge_type[(row < 6) & (col >= 6)] = 1
        edge_type[(row >= 6) & (col < 6)] = 2
        assert edge_type.min() == 0
    
        num_bases = 4
        conv = RGCNConv(16, 32, num_relations=3, num_bases=num_bases, aggr='add')
        out1 = conv(x, edge_index, edge_type)
    
        # Run `to_hetero_with_bases`:
        x_dict = {
            'paper': x[:6],
            'author': x[6:],
        }
        edge_index_dict = {
            ('paper', '_', 'paper'):
            edge_index[:, edge_type == 0],
            ('paper', '_', 'author'):
            edge_index[:, edge_type == 1] - torch.tensor([[0], [6]]),
            ('author', '_', 'paper'):
            edge_index[:, edge_type == 2] - torch.tensor([[6], [0]]),
        }
    
        if torch_geometric.typing.WITH_TORCH_SPARSE:
            adj_t_dict = {
                key: SparseTensor.from_edge_index(edge_index).t()
                for key, edge_index in edge_index_dict.items()
            }
    
        metadata = (list(x_dict.keys()), list(edge_index_dict.keys()))
>       model = to_hetero_with_bases(RGCN(16, 32), metadata, num_bases=num_bases,
                                     debug=False)

[1m[31mtest/nn/test_to_hetero_with_bases_transformer.py[0m:270: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31mtorch_geometric/nn/to_hetero_with_bases_transformer.py[0m:132: in to_hetero_with_bases
    transformer = ToHeteroWithBasesTransformer(module, metadata, num_bases,
[1m[31mtorch_geometric/nn/to_hetero_with_bases_transformer.py[0m:147: in __init__
    super().__init__(module, input_map, debug)
[1m[31mtorch_geometric/nn/fx.py[0m:74: in __init__
    self.gm = symbolic_trace(module)
[1m[31mtorch_geometric/nn/fx.py[0m:375: in symbolic_trace
    return GraphModule(module, Tracer().trace(module, concrete_args))
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <torch_geometric.nn.fx.symbolic_trace.<locals>.Tracer object at 0x7ffcc94d6330>
root = RGCN(
  (conv): GraphConv()
  (lin): Linear(in_features=16, out_features=32, bias=True)
)
concrete_args = None

    @st.compatibility(is_backward_compatible=True)
    def trace(self, root: st.Union[torch.nn.Module, st.Callable[..., Any]],
              concrete_args: Optional[Dict[str, Any]] = None) -> Graph:
    
        if isinstance(root, torch.nn.Module):
            self.root = root
            fn = type(root).forward
            self.submodule_paths = {
                mod: name
                for name, mod in root.named_modules()
            }
        else:
            self.root = torch.nn.Module()
            fn = root
    
        tracer_cls: Optional[st.Type['Tracer']] = getattr(
            self, '__class__', None)
        self.graph = Graph(tracer_cls=tracer_cls)
    
        self.tensor_attrs: Dict[st.Union[torch.Tensor, st.ScriptObject],
                                str] = {}
    
        def collect_tensor_attrs(m: torch.nn.Module,
>                                prefix_atoms: st.List[str]):
[1m[31mE                                AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'[0m

[1m[31mtorch_geometric/nn/fx.py[0m:314: AttributeError
[31m[1m______________________ test_to_hetero_with_bases_validate ______________________[0m

    def test_to_hetero_with_bases_validate():
        model = Net1()
        metadata = (['my test'], [('my test', 'rel', 'my test')])
    
        with pytest.warns(UserWarning, match="letters, numbers and underscores"):
>           model = to_hetero_with_bases(model, metadata, num_bases=4, debug=False)

[1m[31mtest/nn/test_to_hetero_with_bases_transformer.py[0m:296: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31mtorch_geometric/nn/to_hetero_with_bases_transformer.py[0m:132: in to_hetero_with_bases
    transformer = ToHeteroWithBasesTransformer(module, metadata, num_bases,
[1m[31mtorch_geometric/nn/to_hetero_with_bases_transformer.py[0m:147: in __init__
    super().__init__(module, input_map, debug)
[1m[31mtorch_geometric/nn/fx.py[0m:74: in __init__
    self.gm = symbolic_trace(module)
[1m[31mtorch_geometric/nn/fx.py[0m:375: in symbolic_trace
    return GraphModule(module, Tracer().trace(module, concrete_args))
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <torch_geometric.nn.fx.symbolic_trace.<locals>.Tracer object at 0x7ffcc94d4290>
root = Net1(
  (lin1): Linear(in_features=16, out_features=32, bias=True)
  (lin2): Linear(in_features=8, out_features=16, bias=True)
)
concrete_args = None

    @st.compatibility(is_backward_compatible=True)
    def trace(self, root: st.Union[torch.nn.Module, st.Callable[..., Any]],
              concrete_args: Optional[Dict[str, Any]] = None) -> Graph:
    
        if isinstance(root, torch.nn.Module):
            self.root = root
            fn = type(root).forward
            self.submodule_paths = {
                mod: name
                for name, mod in root.named_modules()
            }
        else:
            self.root = torch.nn.Module()
            fn = root
    
        tracer_cls: Optional[st.Type['Tracer']] = getattr(
            self, '__class__', None)
        self.graph = Graph(tracer_cls=tracer_cls)
    
        self.tensor_attrs: Dict[st.Union[torch.Tensor, st.ScriptObject],
                                str] = {}
    
        def collect_tensor_attrs(m: torch.nn.Module,
>                                prefix_atoms: st.List[str]):
[1m[31mE                                AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'[0m

[1m[31mtorch_geometric/nn/fx.py[0m:314: AttributeError

[33mDuring handling of the above exception, another exception occurred:[0m

    def test_to_hetero_with_bases_validate():
        model = Net1()
        metadata = (['my test'], [('my test', 'rel', 'my test')])
    
>       with pytest.warns(UserWarning, match="letters, numbers and underscores"):
[1m[31mE       Failed: DID NOT WARN. No warnings of type (<class 'UserWarning'>,) were emitted.[0m
[1m[31mE        Emitted warnings: [].[0m

[1m[31mtest/nn/test_to_hetero_with_bases_transformer.py[0m:295: Failed
[31m[1m__________________ test_to_hetero_with_bases_on_static_graphs __________________[0m

    def test_to_hetero_with_bases_on_static_graphs():
        x_dict = {
            'paper': torch.randn(4, 100, 16),
            'author': torch.randn(4, 100, 16),
        }
        edge_index_dict = {
            ('paper', 'written_by', 'author'): torch.randint(100, (2, 200)),
            ('author', 'writes', 'paper'): torch.randint(100, (2, 200)),
        }
    
        metadata = list(x_dict.keys()), list(edge_index_dict.keys())
>       model = to_hetero_with_bases(Net4(), metadata, num_bases=4,
                                     in_channels={'x0': 16}, debug=False)

[1m[31mtest/nn/test_to_hetero_with_bases_transformer.py[0m:310: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31mtorch_geometric/nn/to_hetero_with_bases_transformer.py[0m:132: in to_hetero_with_bases
    transformer = ToHeteroWithBasesTransformer(module, metadata, num_bases,
[1m[31mtorch_geometric/nn/to_hetero_with_bases_transformer.py[0m:147: in __init__
    super().__init__(module, input_map, debug)
[1m[31mtorch_geometric/nn/fx.py[0m:74: in __init__
    self.gm = symbolic_trace(module)
[1m[31mtorch_geometric/nn/fx.py[0m:375: in symbolic_trace
    return GraphModule(module, Tracer().trace(module, concrete_args))
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <torch_geometric.nn.fx.symbolic_trace.<locals>.Tracer object at 0x7ffcc94f2210>
root = Net4(
  (conv1): SAGEConv(16, 16, aggr=mean)
  (conv2): SAGEConv(16, 16, aggr=mean)
  (lin1): Linear(in_features=48, out_features=32, bias=True)
)
concrete_args = None

    @st.compatibility(is_backward_compatible=True)
    def trace(self, root: st.Union[torch.nn.Module, st.Callable[..., Any]],
              concrete_args: Optional[Dict[str, Any]] = None) -> Graph:
    
        if isinstance(root, torch.nn.Module):
            self.root = root
            fn = type(root).forward
            self.submodule_paths = {
                mod: name
                for name, mod in root.named_modules()
            }
        else:
            self.root = torch.nn.Module()
            fn = root
    
        tracer_cls: Optional[st.Type['Tracer']] = getattr(
            self, '__class__', None)
        self.graph = Graph(tracer_cls=tracer_cls)
    
        self.tensor_attrs: Dict[st.Union[torch.Tensor, st.ScriptObject],
                                str] = {}
    
        def collect_tensor_attrs(m: torch.nn.Module,
>                                prefix_atoms: st.List[str]):
[1m[31mE                                AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'[0m

[1m[31mtorch_geometric/nn/fx.py[0m:314: AttributeError
[31m[1m________________________ test_to_hetero_with_bases_save ________________________[0m

tmp_path = PosixPath('/build/pytest-of-nixbld/pytest-0/test_to_hetero_with_bases_save0')

    def test_to_hetero_with_bases_save(tmp_path):
        x_dict = {'paper': torch.randn(100, 16), 'author': torch.randn(100, 8)}
        edge_index_dict = {
            ('paper', 'cites', 'paper'):
            torch.randint(100, (2, 200), dtype=torch.long),
            ('paper', 'written_by', 'author'):
            torch.randint(100, (2, 200), dtype=torch.long),
            ('author', 'writes', 'paper'):
            torch.randint(100, (2, 200), dtype=torch.long),
        }
    
>       model = to_hetero_with_bases(
            Net2(),
            (list(x_dict.keys()), list(edge_index_dict.keys())),
            num_bases=4,
            in_channels={'x': 16},
            debug=False,
        )

[1m[31mtest/nn/test_to_hetero_with_bases_transformer.py[0m:330: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31mtorch_geometric/nn/to_hetero_with_bases_transformer.py[0m:132: in to_hetero_with_bases
    transformer = ToHeteroWithBasesTransformer(module, metadata, num_bases,
[1m[31mtorch_geometric/nn/to_hetero_with_bases_transformer.py[0m:147: in __init__
    super().__init__(module, input_map, debug)
[1m[31mtorch_geometric/nn/fx.py[0m:74: in __init__
    self.gm = symbolic_trace(module)
[1m[31mtorch_geometric/nn/fx.py[0m:375: in symbolic_trace
    return GraphModule(module, Tracer().trace(module, concrete_args))
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <torch_geometric.nn.fx.symbolic_trace.<locals>.Tracer object at 0x7ffcc94d61e0>
root = Net2(
  (lin1): Linear(in_features=16, out_features=16, bias=True)
  (conv1): SAGEConv(16, 32, aggr=mean)
  (lin2): Linear(in_features=32, out_features=32, bias=True)
)
concrete_args = None

    @st.compatibility(is_backward_compatible=True)
    def trace(self, root: st.Union[torch.nn.Module, st.Callable[..., Any]],
              concrete_args: Optional[Dict[str, Any]] = None) -> Graph:
    
        if isinstance(root, torch.nn.Module):
            self.root = root
            fn = type(root).forward
            self.submodule_paths = {
                mod: name
                for name, mod in root.named_modules()
            }
        else:
            self.root = torch.nn.Module()
            fn = root
    
        tracer_cls: Optional[st.Type['Tracer']] = getattr(
            self, '__class__', None)
        self.graph = Graph(tracer_cls=tracer_cls)
    
        self.tensor_attrs: Dict[st.Union[torch.Tensor, st.ScriptObject],
                                str] = {}
    
        def collect_tensor_attrs(m: torch.nn.Module,
>                                prefix_atoms: st.List[str]):
[1m[31mE                                AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'[0m

[1m[31mtorch_geometric/nn/fx.py[0m:314: AttributeError
[33m=============================== warnings summary ===============================[0m
torch_geometric/graphgym/config.py:19
  /build/source/torch_geometric/graphgym/config.py:19: UserWarning: Could not define global config object. Please install 'yacs' via 'pip install yacs' in order to use GraphGym
    warnings.warn("Could not define global config object. Please install "

torch_geometric/graphgym/imports.py:14
  /build/source/torch_geometric/graphgym/imports.py:14: UserWarning: Please install 'pytorch_lightning' via  'pip install pytorch_lightning' in order to use GraphGym
    warnings.warn("Please install 'pytorch_lightning' via  "

test/loader/test_dataloader.py: 17 warnings
test/test_edge_index.py: 8 warnings
test/test_index.py: 8 warnings
  /nix/store/vxl8pzgkkw8vdb4agzwm58imrfclmfrx-python3-3.12.11/lib/python3.12/multiprocessing/popen_fork.py:66: DeprecationWarning: This process (pid=2060) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

test/loader/test_dataloader.py::test_pin_memory
test/test_edge_index.py::test_data_loader[True-0-int64]
test/test_edge_index.py::test_data_loader[True-0-int32]
test/test_edge_index.py::test_data_loader[True-2-int64]
test/test_edge_index.py::test_data_loader[True-2-int32]
test/test_index.py::test_data_loader[True-0-int64]
test/test_index.py::test_data_loader[True-0-int32]
test/test_index.py::test_data_loader[True-2-int64]
test/test_index.py::test_data_loader[True-2-int32]
  /nix/store/965qcpmdqba0g0kpw92abh80kdpd5az3-python3.12-torch-2.7.0/lib/python3.12/site-packages/torch/utils/data/dataloader.py:665: UserWarning: 'pin_memory' argument is set as true but no accelerator is found, then device pinned memory won't be used.
    warnings.warn(warn_msg)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
[36m[1m=========================== short test summary info ============================[0m
[31mFAILED[0m test/explain/algorithm/test_explain_algorithm_utils.py::[1mtest_set_clear_mask[0m - AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'
[31mFAILED[0m test/nn/test_sequential.py::[1mtest_sequential_to_hetero[0m - AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'
[31mFAILED[0m test/nn/test_to_fixed_size_transformer.py::[1mtest_to_fixed_size[0m - AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'
[31mFAILED[0m test/nn/test_to_hetero_transformer.py::[1mtest_to_hetero_basic[0m - AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'
[31mFAILED[0m test/nn/test_to_hetero_transformer.py::[1mtest_to_hetero_with_gcn[0m - AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'
[31mFAILED[0m test/nn/test_to_hetero_transformer.py::[1mtest_to_hetero_with_basic_model[0m - AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'
[31mFAILED[0m test/nn/test_to_hetero_transformer.py::[1mtest_to_hetero_and_rgcn_equal_output[0m - AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'
[31mFAILED[0m test/nn/test_to_hetero_transformer.py::[1mtest_graph_level_to_hetero[0m - AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'
[31mFAILED[0m test/nn/test_to_hetero_transformer.py::[1mtest_hetero_transformer_self_loop_error[0m - AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'
[31mFAILED[0m test/nn/test_to_hetero_transformer.py::[1mtest_to_hetero_validate[0m - Failed: DID NOT WARN. No warnings of type (<class 'UserWarning'>,) were emitted.
 Emitted warnings: [].
[31mFAILED[0m test/nn/test_to_hetero_transformer.py::[1mtest_to_hetero_on_static_graphs[0m - AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'
[31mFAILED[0m test/nn/test_to_hetero_with_bases_transformer.py::[1mtest_to_hetero_with_bases[0m - AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'
[31mFAILED[0m test/nn/test_to_hetero_with_bases_transformer.py::[1mtest_to_hetero_with_bases_and_rgcn_equal_output[0m - AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'
[31mFAILED[0m test/nn/test_to_hetero_with_bases_transformer.py::[1mtest_to_hetero_with_bases_validate[0m - Failed: DID NOT WARN. No warnings of type (<class 'UserWarning'>,) were emitted.
 Emitted warnings: [].
[31mFAILED[0m test/nn/test_to_hetero_with_bases_transformer.py::[1mtest_to_hetero_with_bases_on_static_graphs[0m - AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'
[31mFAILED[0m test/nn/test_to_hetero_with_bases_transformer.py::[1mtest_to_hetero_with_bases_save[0m - AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'
[31m= [31m[1m16 failed[0m, [32m5382 passed[0m, [33m1053 skipped[0m, [33m4 deselected[0m, [33m44 warnings[0m[31m in 100.58s (0:01:40)[0m[31m =[0m
```
